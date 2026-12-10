import 'dart:async';
import 'dart:io';

import 'package:fread/application/states/article/article_states.dart';
import 'package:fread/config/app_config.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/cubit/safe_cubit.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/parsing/markdown_utils.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/domain/entities/article/article_entities.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/library/library_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/repositories/article/article_repository.dart';
import 'package:fread/domain/repositories/library/library_repository.dart';
import 'package:fread/domain/repositories/settings/settings_repository.dart';
import 'package:fread/domain/services/mirror_resolver.dart';
import 'package:path_provider/path_provider.dart';

class ArticleCubit extends SafeCubit<ArticleState> {
  ArticleCubit({
    required this._articles,
    required this._library,
    MirrorResolver? resolver,
    SettingsRepository? settings,
    this.onDownloadStateChanged,
  }) : _resolver = resolver ?? MirrorResolver(),
       super(const ArticleState.initial()) {
    _settings = settings;
  }

  final ArticleRepository _articles;
  final LibraryRepository _library;
  final MirrorResolver _resolver;
  late final SettingsRepository? _settings;
  final void Function(bool downloading)? onDownloadStateChanged;

  double _progress = 0;
  int _loadGeneration = 0;
  CancellationToken? _loadToken;
  CancellationToken? _downloadToken;
  Timer? _progressDebounce;
  Timer? _rateLimitTimer;

  static List<String> get nativeMirrorIds => Endpoint.mirrorCatalog
      .where((source) => source.kind == MirrorKind.native)
      .map((source) => source.id)
      .toList();

  ArticleData get _data => state.when(
    initial: () => const ArticleData(),
    loading: (data) => data,
    loaded: (data) => data,
    offline: (data) => data,
    failure: (_, data) => data,
  );

  void _update(ArticleData data) {
    state.maybeWhen(
      loaded: (_) => emit(ArticleState.loaded(data)),
      offline: (_) => emit(ArticleState.offline(data)),
      loading: (_) => emit(ArticleState.loading(data)),
      failure: (failure, _) => emit(ArticleState.failure(failure, data)),
      orElse: () => emit(ArticleState.loaded(data)),
    );
  }

  /// Clears a non-fatal action error after the UI has shown it once.
  void dismissError() {
    if (_data.errorMessage == null) return;
    _update(_data.copyWith(errorMessage: null));
  }

  String _webFallbackFor(String target) {
    final webSources = _resolver.sources
        .where((s) => s.kind == MirrorKind.web)
        .toList();
    if (webSources.isNotEmpty) {
      return _resolver.build(webSources.first, target);
    }
    return _resolver.resolve(target) ?? target;
  }

  bool _hasRemainingNativeMirror(Set<String> attempted) =>
      nativeMirrorIds.any((id) => !attempted.contains(id));

  Future<void> load({
    required String target,
    ArticleCardEntity? card,
    bool offlineOnly = false,
    String? mirrorId,
    ArticleSource source = ArticleSource.unknown,
    double? resumeProgress,
    bool refresh = false,
  }) async {
    final gen = ++_loadGeneration;
    _loadToken?.cancel();
    _loadToken = CancellationToken();
    final token = _loadToken!;
    _stopRateLimitTimer();

    final initialMirror =
        mirrorId ??
        _resolver.preferredId ??
        (_resolver.sources.isNotEmpty ? _resolver.sources.first.id : 'freedium');
    final attempted = <String>{initialMirror};
    final webUrl = _webFallbackFor(target);

    var data = ArticleData(
      target: target,
      card: card,
      source: source,
      resumeProgress: resumeProgress,
      attemptedMirrors: attempted,
      webFallbackUrl: webUrl,
      canTryAnotherMirror: _hasRemainingNativeMirror(attempted),
    );
    emit(ArticleState.loading(data));

    if (offlineOnly) {
      final offline = await _articles.readOffline(target);
      if (isClosed || gen != _loadGeneration) return;
      await offline.fold(
        (failure) async => emit(ArticleState.failure(failure, data)),
        (article) async {
          if (article == null) {
            emit(
              ArticleState.failure(
                const Failure(
                  code: ErrorCode.offlineMissing,
                  message: 'Offline copy not found',
                  displayMessage: 'Offline copy not found.',
                ),
                data,
              ),
            );
          } else {
            await _complete(article, offline: true, gen: gen);
          }
        },
      );
      return;
    }

    var result = await _articles.fetch(
      target: target,
      mirrorId: mirrorId,
      refresh: refresh,
      cancel: token,
    );
    if (isClosed || gen != _loadGeneration) return;

    // Automatic fallback across remaining native mirrors before offline/WebView.
    var failure = result.failureOrNull;
    if (failure != null &&
        _resolver.autoFallback &&
        failure.code != ErrorCode.cancelled &&
        failure.code != ErrorCode.invalidUrl &&
        failure.code != ErrorCode.rateLimited) {
      while (failure != null) {
        final next = _resolver.nextFallbackSource(
          attempted: attempted,
          preferKind: MirrorKind.native,
        );
        if (next == null || next.kind != MirrorKind.native) break;
        attempted.add(next.id);
        data = data.copyWith(
          attemptedMirrors: {...attempted},
          canTryAnotherMirror: _hasRemainingNativeMirror(attempted),
        );
        emit(ArticleState.loading(data));
        result = await _articles.fetch(
          target: target,
          mirrorId: next.id,
          refresh: true,
          cancel: token,
        );
        if (isClosed || gen != _loadGeneration) return;
        failure = result.failureOrNull;
        if (failure?.code == ErrorCode.rateLimited ||
            failure?.code == ErrorCode.cancelled) {
          break;
        }
      }
    }

    if (failure != null) {
      await _fallbackToOffline(target, failure, data, gen: gen);
      return;
    }
    await _complete(result.valueOrNull!, offline: false, gen: gen);
  }

  Future<void> _fallbackToOffline(
    String target,
    Failure failure,
    ArticleData current, {
    required int gen,
  }) async {
    final offline = await _articles.readOffline(target);
    if (isClosed || gen != _loadGeneration) return;
    final article = offline.valueOrNull;
    if (article != null) {
      await _complete(article, offline: true, gen: gen);
      return;
    }
    if (failure.code == ErrorCode.rateLimited) {
      _startRateLimitCooldown(failure, current);
      return;
    }
    emit(ArticleState.failure(failure, current));
  }

  void _startRateLimitCooldown(Failure failure, ArticleData current) {
    _stopRateLimitTimer();
    var remaining = AppConfig.rateLimitCooldown.inSeconds;
    emit(
      ArticleState.failure(
        failure,
        current.copyWith(rateLimitSecondsRemaining: remaining),
      ),
    );
    _rateLimitTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (isClosed) {
        timer.cancel();
        return;
      }
      remaining--;
      if (remaining <= 0) {
        timer.cancel();
        emit(
          ArticleState.failure(
            failure,
            _data.copyWith(rateLimitSecondsRemaining: 0),
          ),
        );
      } else {
        emit(
          ArticleState.failure(
            failure,
            _data.copyWith(rateLimitSecondsRemaining: remaining),
          ),
        );
      }
    });
  }

  void _stopRateLimitTimer() {
    _rateLimitTimer?.cancel();
    _rateLimitTimer = null;
  }

  Future<void> _complete(
    ArticleEntity article, {
    required bool offline,
    required int gen,
  }) async {
    final current = _data;
    final favorite = await _library.isFavorite(article.slug);
    final metaResult = await _articles.getOfflineMeta(
      article.url.isNotEmpty ? article.url : article.slug,
    );
    final historyResult = await _library.history();
    if (isClosed || gen != _loadGeneration) return;

    final existingHistory = historyResult.valueOrNull
        ?.where((h) => h.slug == article.slug)
        .firstOrNull;
    final savedProgress = current.resumeProgress ?? existingHistory?.progress;
    _progress = (savedProgress ?? 0.0).clamp(0.0, 1.0);
    // Resume snackbar only appears when progress is 5–95% (`FEATURES.md §8`).
    final promptResume =
        savedProgress != null && savedProgress >= 0.05 && savedProgress <= 0.95
        ? savedProgress
        : null;

    final offlineMeta = metaResult.valueOrNull;
    final hasOffline = offline || offlineMeta != null;
    final hasUpdate =
        !offline &&
        offlineMeta != null &&
        ((article.contentHash.isNotEmpty &&
                offlineMeta.contentHash.isNotEmpty &&
                article.contentHash != offlineMeta.contentHash) ||
            (article.updatedAt != null &&
                offlineMeta.updatedAt != null &&
                article.updatedAt!.isAfter(offlineMeta.updatedAt!)));

    final target = current.target.isNotEmpty
        ? current.target
        : (article.url.isNotEmpty ? article.url : article.freediumUrl);
    final attempted = {...current.attemptedMirrors, article.mirrorId};

    final data = current.copyWith(
      target: target,
      article: article,
      card: current.card ?? cardFromArticle(article),
      isFavorite: favorite,
      hasOfflineCopy: hasOffline,
      hasUpdateAvailable: hasUpdate,
      isDownloading: false,
      downloadProgress: hasOffline ? 1 : current.downloadProgress,
      attemptedMirrors: attempted,
      resumeProgress: promptResume,
      rateLimitSecondsRemaining: 0,
      webFallbackUrl: _webFallbackFor(target),
      canTryAnotherMirror: _hasRemainingNativeMirror(attempted),
    );
    emit(offline ? ArticleState.offline(data) : ArticleState.loaded(data));
    if (hasOffline) {
      await _library.touchOfflineOpened(article.slug);
    }
    await recordOpened();
  }

  Future<bool> tryAnotherMirror() async {
    final current = _data;
    final target = current.target.isNotEmpty
        ? current.target
        : (current.article?.url.isNotEmpty == true
              ? current.article!.url
              : current.article?.freediumUrl ?? '');
    if (target.isEmpty) return false;

    final attempted = {...current.attemptedMirrors};
    String? next;
    for (final id in nativeMirrorIds) {
      if (!attempted.contains(id)) {
        next = id;
        break;
      }
    }
    if (next == null) return false;

    final gen = ++_loadGeneration;
    _loadToken?.cancel();
    _loadToken = CancellationToken();
    final nextAttempted = {...attempted, next};
    final updated = current.copyWith(
      attemptedMirrors: nextAttempted,
      canTryAnotherMirror: _hasRemainingNativeMirror(nextAttempted),
    );
    emit(ArticleState.loading(updated));

    final result = await _articles.fetch(
      target: target,
      refresh: true,
      mirrorId: next,
      cancel: _loadToken,
    );
    if (isClosed || gen != _loadGeneration) return false;
    final failure = result.failureOrNull;
    if (failure != null) {
      if (failure.code == ErrorCode.rateLimited) {
        _startRateLimitCooldown(failure, updated);
      } else {
        emit(ArticleState.failure(failure, updated));
      }
      return false;
    }
    await _complete(result.valueOrNull!, offline: false, gen: gen);
    return true;
  }

  Future<void> toggleFavorite() async {
    final current = _data;
    final card =
        current.card ??
        (current.article == null ? null : cardFromArticle(current.article!));
    if (card == null) return;
    final result = await _library.toggleFavorite(card);
    if (isClosed) return;
    result.fold(
      (failure) =>
          _update(_data.copyWith(errorMessage: failure.displayMessage)),
      (_) => _update(_data.copyWith(isFavorite: !_data.isFavorite)),
    );
  }

  Future<void> downloadOffline({bool fullSizeImages = false}) async {
    final current = _data;
    final article = current.article;
    if (article == null || current.isDownloading) return;
    _downloadToken = CancellationToken();
    onDownloadStateChanged?.call(true);
    _update(current.copyWith(isDownloading: true, downloadProgress: 0));
    try {
      final result = await _articles.downloadOffline(
        article: article,
        fullSizeImages: fullSizeImages,
        cancel: _downloadToken,
        onProgress: (progress) {
          if (isClosed) return;
          _update(
            _data.copyWith(
              downloadProgress: progress.fraction,
              isDownloading: true,
            ),
          );
        },
      );
      if (isClosed) return;
      await result.fold(
        (failure) async => _update(
          _data.copyWith(
            isDownloading: false,
            errorMessage: failure.displayMessage,
          ),
        ),
        (download) async {
          _update(
            _data.copyWith(
              isDownloading: false,
              downloadProgress: 1,
              hasOfflineCopy: true,
              hasUpdateAvailable: false,
            ),
          );
          final settingsResult = await _settings?.load();
          final budgetMb = settingsResult?.valueOrNull?.cacheBudgetMb ?? 250;
          await _library.evictToBudget(budgetMb);
        },
      );
    } finally {
      onDownloadStateChanged?.call(false);
    }
  }

  void cancelDownload() {
    _downloadToken?.cancel();
    _update(_data.copyWith(isDownloading: false));
  }

  Future<void> deleteOfflineCopy() async {
    final article = _data.article;
    if (article == null) return;
    final result = await _articles.deleteOffline(article.slug);
    if (isClosed) return;
    result.fold(
      (failure) =>
          _update(_data.copyWith(errorMessage: failure.displayMessage)),
      (_) => _update(
        _data.copyWith(hasOfflineCopy: false, hasUpdateAvailable: false),
      ),
    );
  }

  Future<void> recordOpened() async {
    final article = _data.article;
    if (article == null) return;
    await _library.recordHistory(
      HistoryEntryEntity(
        slug: article.slug,
        title: article.title,
        url: article.url.isNotEmpty ? article.url : article.freediumUrl,
        readAt: DateTime.now().toUtc(),
        progress: _progress,
        source: _data.source,
        coverUrl: article.imageUrl,
        mirrorId: article.mirrorId,
      ),
    );
  }

  /// Debounces progress writes to at most once every 2 seconds (`FEATURES.md §8`).
  void scheduleProgressSave(double progress) {
    _progress = progress.clamp(0.0, 1.0);
    _progressDebounce?.cancel();
    _progressDebounce = Timer(AppConfig.progressSaveDebounce, () {
      if (!isClosed) recordOpened();
    });
  }

  Future<void> saveProgress(double progress) async {
    _progressDebounce?.cancel();
    _progress = progress.clamp(0.0, 1.0);
    await recordOpened();
  }

  // -- Export helpers (`FR-165`) ----------------------------------------
  String? exportMarkdown({
    bool includeImages = true,
    bool includeMetadata = false,
  }) {
    final article = _data.article;
    if (article == null) return null;
    // Keep remote URLs so exported Markdown is portable (`FEATURES.md §16A`).
    return formatArticleMarkdown(
      article,
      includeImages: includeImages,
      includeMetadata: includeMetadata,
    );
  }

  String? exportPlainText() {
    final article = _data.article;
    if (article == null) return null;
    final body = article.markdown.trim().isNotEmpty
        ? markdownToText(article.markdown)
        : cleanText(article.html);
    return '${article.title}\n\n$body'.trim();
  }

  String? exportHtml() => _data.article?.html;

  Future<File?> writeExportFile({
    required bool html,
    bool includeImages = true,
    bool includeMetadata = false,
  }) async {
    final article = _data.article;
    if (article == null) return null;
    final content = html
        ? article.html
        : exportMarkdown(
            includeImages: includeImages,
            includeMetadata: includeMetadata,
          );
    if (content == null) return null;
    final tempDir = await getTemporaryDirectory();
    final safeSlug = slugifyFileName(
      article.slug.isNotEmpty ? article.slug : article.title,
      maxLength: 74,
    );
    final ext = html ? '.html' : '.md';
    final file = File('${tempDir.path}/$safeSlug$ext');
    await file.writeAsString(content, flush: true);
    return file;
  }

  ArticleCardEntity cardFromArticle(ArticleEntity article) => ArticleCardEntity(
    slug: article.slug,
    title: article.title,
    url: article.url.isNotEmpty ? article.url : article.freediumUrl,
    excerpt: article.subtitle,
    creator: article.authors.join(', '),
    readingTime:
        int.tryParse(
          RegExp(r'\d+').firstMatch(article.readingTime)?.group(0) ?? '',
        ) ??
        0,
    publishedAt: article.publishedAt,
    imageUrl: article.imageUrl,
    originalUrl: article.url,
    source: _data.source,
  );

  @override
  Future<void> close() {
    _progressDebounce?.cancel();
    if (_data.article != null && _progress > 0) {
      unawaited(recordOpened());
    }
    _stopRateLimitTimer();
    _loadToken?.cancel();
    _downloadToken?.cancel();
    return super.close();
  }
}
