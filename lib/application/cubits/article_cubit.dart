import 'package:fread/application/states/article_states.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/cubit/safe_cubit.dart';
import 'package:fread/core/networks/error_handler.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/domain/entities/article/article_entities.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/library/library_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/repositories/article_repository.dart';
import 'package:fread/domain/repositories/library_repository.dart';

class ArticleCubit extends SafeCubit<ArticleState> {
  ArticleCubit({required this._articles, required this._library})
    : super(const ArticleState.initial());

  final ArticleRepository _articles;
  final LibraryRepository _library;

  double _progress = 0;
  CancellationToken? _downloadToken;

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

  Future<void> load({
    required String target,
    ArticleCardEntity? card,
    bool offlineOnly = false,
    String? mirrorId,
    ArticleSource source = ArticleSource.unknown,
    double? resumeProgress,
  }) async {
    _progress = resumeProgress ?? 0;
    final data = ArticleData(
      card: card,
      source: source,
      resumeProgress: resumeProgress,
      attemptedMirrors: mirrorId == null ? const {} : {mirrorId},
    );
    emit(ArticleState.loading(data));

    if (offlineOnly) {
      final offline = await _articles.readOffline(target);
      offline.fold((failure) => emit(ArticleState.failure(failure, data)), (
        article,
      ) {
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
          _complete(article, offline: true);
        }
      });
      return;
    }

    final result = await _articles.fetch(target: target, mirrorId: mirrorId);
    final failure = result.failureOrNull;
    if (failure != null) {
      await _fallbackToOffline(target, failure);
      return;
    }
    await _complete(result.valueOrNull!, offline: false);
  }

  Future<void> _fallbackToOffline(String target, Failure failure) async {
    final offline = await _articles.readOffline(target);
    final article = offline.valueOrNull;
    if (article != null) {
      await _complete(article, offline: true);
      return;
    }
    emit(ArticleState.failure(failure, _data));
  }

  Future<void> _complete(ArticleEntity article, {required bool offline}) async {
    final current = _data;
    final favorite = await _library.isFavorite(article.slug);
    final offlineList = await _library.offline();
    final hasOffline =
        offlineList.valueOrNull?.any((item) => item.slug == article.slug) ??
        false;
    final data = current.copyWith(
      article: article,
      card: current.card ?? cardFromArticle(article),
      isFavorite: favorite,
      hasOfflineCopy: hasOffline,
      isDownloading: false,
      downloadProgress: hasOffline ? 1 : current.downloadProgress,
    );
    emit(offline ? ArticleState.offline(data) : ArticleState.loaded(data));
    await recordOpened();
  }

  Future<bool> tryAnotherMirror() async {
    final current = _data;
    final article = current.article;
    if (article == null) return false;
    final target = article.url.isNotEmpty ? article.url : article.freediumUrl;
    final attempted = {...current.attemptedMirrors};
    String? next;
    for (final id in nativeMirrorIds) {
      if (!attempted.contains(id)) {
        next = id;
        break;
      }
    }
    if (next == null) return false;

    emit(
      ArticleState.loading(
        current.copyWith(attemptedMirrors: {...attempted, next}),
      ),
    );
    final result = await _articles.fetch(
      target: target,
      refresh: true,
      mirrorId: next,
    );
    final failure = result.failureOrNull;
    if (failure != null) {
      emit(ArticleState.failure(failure, _data));
      return false;
    }
    await _complete(result.valueOrNull!, offline: false);
    return true;
  }

  Future<void> toggleFavorite() async {
    final current = _data;
    final card =
        current.card ??
        (current.article == null ? null : cardFromArticle(current.article!));
    if (card == null) return;
    final result = await _library.toggleFavorite(card);
    result.fold(
      (failure) =>
          _update(_data.copyWith(errorMessage: failure.displayMessage)),
      (_) => _update(_data.copyWith(isFavorite: !_data.isFavorite)),
    );
  }

  Future<void> downloadOffline() async {
    final current = _data;
    final article = current.article;
    if (article == null || current.isDownloading) return;
    _downloadToken = CancellationToken();
    _update(current.copyWith(isDownloading: true, downloadProgress: 0));
    final result = await _articles.downloadOffline(
      article: article,
      cancel: _downloadToken,
      onProgress: (progress) {
        _update(
          _data.copyWith(
            downloadProgress: progress.fraction,
            isDownloading: true,
          ),
        );
      },
    );
    result.fold(
      (failure) => _update(
        _data.copyWith(
          isDownloading: false,
          errorMessage: failure.displayMessage,
        ),
      ),
      (download) => _update(
        _data.copyWith(
          isDownloading: false,
          downloadProgress: 1,
          hasOfflineCopy: true,
        ),
      ),
    );
  }

  void cancelDownload() {
    _downloadToken?.cancel();
    _update(_data.copyWith(isDownloading: false));
  }

  Future<void> deleteOfflineCopy() async {
    final article = _data.article;
    if (article == null) return;
    final result = await _articles.deleteOffline(article.slug);
    result.fold(
      (failure) =>
          _update(_data.copyWith(errorMessage: failure.displayMessage)),
      (_) => _update(_data.copyWith(hasOfflineCopy: false)),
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

  Future<void> saveProgress(double progress) async {
    _progress = progress.clamp(0.0, 1.0);
    await recordOpened();
  }

  ArticleCardEntity cardFromArticle(ArticleEntity article) => ArticleCardEntity(
    slug: article.slug,
    title: article.title,
    url: article.url.isNotEmpty ? article.url : article.freediumUrl,
    excerpt: article.subtitle,
    creator: article.authorLabel,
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
    _downloadToken?.cancel();
    return super.close();
  }
}
