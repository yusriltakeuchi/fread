import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/article_cubit.dart';
import 'package:fread/application/cubits/library_cubit.dart';
import 'package:fread/application/cubits/reader_settings_cubit.dart';
import 'package:fread/application/states/app_states.dart';
import 'package:fread/application/states/article_states.dart';
import 'package:fread/config/app_config.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/design_system/reader_palette.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/networks/error_handler.dart';
import 'package:fread/core/utils/date_utils.dart';
import 'package:fread/domain/entities/article/article_entities.dart';
import 'package:fread/domain/entities/settings/settings_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/injection/injector.dart';
import 'package:fread/presentation/widgets/fread_badge.dart';
import 'package:fread/presentation/widgets/fread_controls.dart';
import 'package:fread/presentation/widgets/fread_image.dart';
import 'package:fread/presentation/widgets/fread_overlays.dart';
import 'package:fread/presentation/widgets/fread_states.dart';
import 'package:fread/routing/router.dart';
import 'package:fread/routing/route_args.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';
import 'package:url_launcher/url_launcher.dart';

ArticleData _dataOf(ArticleState state) => state.when(
  initial: () => const ArticleData(),
  loading: (data) => data,
  loaded: (data) => data,
  offline: (data) => data,
  failure: (_, data) => data,
);

@RoutePage()
class ArticleScreen extends StatelessWidget {
  const ArticleScreen({super.key, required this.args});

  final ArticlePageArgs args;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ArticleCubit>(
      create: (_) => getIt<ArticleCubit>(),
      child: _ArticleView(args: args),
    );
  }
}

class _ArticleView extends StatefulWidget {
  const _ArticleView({required this.args});

  final ArticlePageArgs args;

  @override
  State<_ArticleView> createState() => _ArticleViewState();
}

class _ArticleViewState extends State<_ArticleView> {
  final _scrollController = ScrollController();
  Timer? _saveTimer;
  bool _autoDownloaded = false;
  bool _resumed = false;
  bool _librarySynced = false;
  double _progress = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ArticleCubit>().load(
        target: widget.args.target,
        card: widget.args.card,
        offlineOnly: widget.args.offlineOnly,
        mirrorId: widget.args.mirrorId,
        source: widget.args.source,
        resumeProgress: widget.args.resumeProgress,
      );
    });
  }

  @override
  void dispose() {
    _saveTimer?.cancel();
    if (_progress > 0 &&
        _dataOf(context.read<ArticleCubit>().state).article != null) {
      unawaited(context.read<ArticleCubit>().saveProgress(_progress));
    }
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.maxScrollExtent <= 0) return;
    final fraction = (position.pixels / position.maxScrollExtent).clamp(
      0.0,
      1.0,
    );
    _progress = fraction;
    _saveTimer?.cancel();
    _saveTimer = Timer(
      AppConfig.progressSaveDebounce,
      () => context.read<ArticleCubit>().saveProgress(fraction),
    );
  }

  void _resumeIfNeeded() {
    if (_resumed || !_scrollController.hasClients) return;
    final resume = widget.args.resumeProgress ?? 0;
    if (resume <= 0.02) return;
    _resumed = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.jumpTo(
        (_scrollController.position.maxScrollExtent * resume).clamp(
          0,
          _scrollController.position.maxScrollExtent,
        ),
      );
    });
  }

  void _openGallery(ArticleEntity article, String url) {
    if (article.images.isEmpty) return;
    final images = article.images
        .map(
          (image) => GalleryImage(
            url: image.fullUrl.isNotEmpty ? image.fullUrl : image.url,
            localPath: image.localPath,
            caption: image.caption.isNotEmpty ? image.caption : image.alt,
          ),
        )
        .toList();
    final key = _stripQuery(url);
    var index = images.indexWhere((image) => _stripQuery(image.url) == key);
    if (index < 0) index = 0;
    context.router.push(
      ImageGalleryRoute(
        args: ImageGalleryPageArgs(images: images, initialIndex: index),
      ),
    );
  }

  String _stripQuery(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return url;
    return uri.replace(query: '', fragment: '').toString();
  }

  Future<void> _share(ArticleEntity article) async {
    final url = article.url.isNotEmpty ? article.url : article.freediumUrl;
    await SharePlus.instance.share(
      ShareParams(text: url, subject: article.title),
    );
  }

  Future<void> _shareMarkdown(ArticleEntity article) async {
    final body = article.markdown.trim().isNotEmpty
        ? article.markdown
        : article.html;
    await SharePlus.instance.share(
      ShareParams(text: '# ${article.title}\n\n$body', subject: article.title),
    );
  }

  Future<void> _copyLink(ArticleEntity article) async {
    final url = article.url.isNotEmpty ? article.url : article.freediumUrl;
    await Clipboard.setData(ClipboardData(text: url));
    if (!mounted) return;
    showFreadSnackBar(context, context.l10n.copyLink);
  }

  Future<void> _openOriginal(ArticleEntity article) async {
    final raw = article.url.isNotEmpty ? article.url : article.freediumUrl;
    final uri = Uri.tryParse(raw);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  void _showMore(ArticleData data) {
    final l10n = context.l10n;
    final article = data.article;
    if (article == null) return;
    final cubit = context.read<ArticleCubit>();
    showFreadSheet<void>(
      context,
      title: l10n.articleActions,
      children: [
        FreadSheetAction(
          icon: TablerIcons.download,
          label: data.hasOfflineCopy ? l10n.updateCopy : l10n.download,
          onTap: () {
            Navigator.of(context).pop();
            cubit.downloadOffline();
          },
        ),
        if (data.hasOfflineCopy)
          FreadSheetAction(
            icon: TablerIcons.trash,
            label: l10n.removeOffline,
            destructive: true,
            onTap: () {
              Navigator.of(context).pop();
              cubit.deleteOfflineCopy();
            },
          ),
        FreadSheetAction(
          icon: TablerIcons.share,
          label: l10n.share,
          onTap: () {
            Navigator.of(context).pop();
            _share(article);
          },
        ),
        FreadSheetAction(
          icon: TablerIcons.copy,
          label: l10n.copyLink,
          onTap: () {
            Navigator.of(context).pop();
            _copyLink(article);
          },
        ),
        FreadSheetAction(
          icon: TablerIcons.fileText,
          label: l10n.exportMarkdown,
          onTap: () {
            Navigator.of(context).pop();
            _shareMarkdown(article);
          },
        ),
        FreadSheetAction(
          icon: TablerIcons.externalLink,
          label: l10n.openOriginal,
          onTap: () {
            Navigator.of(context).pop();
            _openOriginal(article);
          },
        ),
        FreadSheetAction(
          icon: TablerIcons.palette,
          label: l10n.appearance,
          onTap: () {
            Navigator.of(context).pop();
            context.router.push(const ReaderAppearanceRoute());
          },
        ),
      ],
    );
  }

  void _showToc(ArticleEntity article) {
    showFreadSheet<void>(
      context,
      title: context.l10n.tableOfContents,
      children: [
        for (final entry in article.tableOfContents)
          Padding(
            padding: EdgeInsets.only(
              left: (entry.level - 3).clamp(0, 3) * 12.0,
              top: 6,
              bottom: 6,
            ),
            child: Text(entry.label, style: AppTypography.bodySecondary),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final readerState = context.watch<ReaderSettingsCubit>().state;
    final prefs = readerState.when(
      initial: (prefs) => prefs,
      ready: (prefs) => prefs,
      failure: (_, prefs) => prefs,
    );
    final palette = ReaderPalette.resolve(
      prefs.themeMode,
      MediaQuery.platformBrightnessOf(context),
    );

    return BlocConsumer<ArticleCubit, ArticleState>(
      listenWhen: (previous, current) => previous != current,
      listener: (context, articleState) {
        final data = _dataOf(articleState);
        final isLoaded = articleState.maybeWhen(
          loaded: (_) => true,
          offline: (_) => true,
          orElse: () => false,
        );
        articleState.maybeWhen(
          failure: (failure, _) =>
              showFreadSnackBar(context, failure.displayMessage),
          orElse: () {},
        );
        final actionError = data.errorMessage;
        if (actionError != null) {
          showFreadSnackBar(context, actionError);
          context.read<ArticleCubit>().dismissError();
        }
        if (isLoaded) {
          _resumeIfNeeded();
          if (widget.args.autoDownload &&
              !_autoDownloaded &&
              !data.hasOfflineCopy &&
              !data.isDownloading) {
            _autoDownloaded = true;
            context.read<ArticleCubit>().downloadOffline();
          }
        }
        final hasCompleteCopy =
            data.hasOfflineCopy &&
            data.downloadProgress >= 1 &&
            !data.isDownloading;
        if (hasCompleteCopy && !_librarySynced) {
          _librarySynced = true;
          context.read<LibraryCubit>().load();
        } else if (!hasCompleteCopy) {
          _librarySynced = false;
        }
      },
      builder: (context, articleState) {
        final data = _dataOf(articleState);
        final failure = articleState.maybeWhen(
          failure: (failure, _) => failure,
          orElse: () => null,
        );
        final isLoading = articleState.maybeWhen(
          initial: () => true,
          loading: (_) => true,
          orElse: () => false,
        );
        final isOffline = articleState.maybeWhen(
          offline: (_) => true,
          orElse: () => false,
        );
        return Scaffold(
          appBar: _appBar(context, data, isLoading, palette),
          body: _body(
            context,
            data,
            failure,
            isOffline,
            isLoading,
            palette,
            prefs,
          ),
          bottomNavigationBar: data.isDownloading
              ? _DownloadBar(progress: data.downloadProgress)
              : null,
        );
      },
    );
  }

  PreferredSizeWidget _appBar(
    BuildContext context,
    ArticleData data,
    bool isLoading,
    ReaderPalette palette,
  ) {
    final article = data.article;
    final l10n = context.l10n;
    return AppBar(
      backgroundColor: AppColors.background,
      leading: IconButton(
        tooltip: context.l10n.back,
        onPressed: () => context.router.maybePop(),
        icon: const Icon(TablerIcons.arrowLeft),
      ),
      actions: [
        if (article != null && article.hasToc)
          IconButton(
            tooltip: l10n.tableOfContents,
            onPressed: () => _showToc(article),
            icon: const Icon(TablerIcons.list),
          ),
        if (article != null)
          IconButton(
            tooltip: data.isFavorite ? l10n.unfavorite : l10n.favorite,
            onPressed: () => context.read<ArticleCubit>().toggleFavorite(),
            icon: Icon(
              data.isFavorite ? TablerIcons.heartFilled : TablerIcons.heart,
              color: data.isFavorite ? AppColors.primary : null,
            ),
          ),
        if (article != null)
          IconButton(
            tooltip: l10n.more,
            onPressed: () => _showMore(data),
            icon: const Icon(TablerIcons.dots),
          ),
      ],
      bottom: article != null && !isLoading
          ? PreferredSize(
              preferredSize: const Size.fromHeight(2),
              child: LinearProgressIndicator(
                value: _progress,
                minHeight: 2,
                backgroundColor: AppColors.border,
              ),
            )
          : null,
    );
  }

  Widget _body(
    BuildContext context,
    ArticleData data,
    Failure? failure,
    bool isOffline,
    bool isLoading,
    ReaderPalette palette,
    ReaderPreferencesEntity prefs,
  ) {
    final l10n = context.l10n;
    final article = data.article;
    final canTryMirror = data.attemptedMirrors.length < 2;
    if (article == null) {
      if (!isLoading) {
        return FreadErrorState(
          message: failure?.displayMessage ?? l10n.errorUnknown,
          onRetry: () => context.read<ArticleCubit>().load(
            target: widget.args.target,
            card: widget.args.card,
            offlineOnly: widget.args.offlineOnly,
            source: widget.args.source,
          ),
          secondaryLabel: canTryMirror ? l10n.tryAnotherMirror : null,
          onSecondary: canTryMirror
              ? () => context.read<ArticleCubit>().tryAnotherMirror()
              : null,
        );
      }
      return const FreadLoadingState(count: 3);
    }

    final fontFamily = prefs.fontFamily.assetFamily;
    final fontSize = prefs.fontSize;
    final lineHeight = prefs.lineHeight;
    final textAlign = prefs.textAlign == ReaderTextAlign.justify
        ? TextAlign.justify
        : TextAlign.start;

    return Container(
      color: palette.background,
      child: ListView(
        controller: _scrollController,
        padding: const EdgeInsets.fromLTRB(
          AppConfig.readerHorizontalPadding,
          AppSpacing.lg,
          AppConfig.readerHorizontalPadding,
          AppSpacing.xxxl,
        ),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppConfig.readerMaxWidth,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (isOffline)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: FreadBadge(
                        label: l10n.offlineCopy,
                        tone: FreadBadgeTone.success,
                        icon: TablerIcons.download,
                      ),
                    ),
                  if (article.imageUrl?.isNotEmpty ?? false) ...[
                    FreadImage(
                      url: article.imageUrl,
                      height: 220,
                      borderRadius: AppRadius.lg,
                      semanticLabel: article.title,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                  ],
                  Text(
                    article.title,
                    style: AppTypography.display.copyWith(
                      color: palette.textPrimary,
                      fontSize: 30,
                      height: 1.18,
                    ),
                  ),
                  if (article.subtitle.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      article.subtitle,
                      style: AppTypography.subtitle.copyWith(
                        color: palette.textSecondary,
                        fontSize: 15,
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        article.authorLabel,
                        style: AppTypography.monoSmall.copyWith(
                          color: palette.textSecondary,
                        ),
                      ),
                      if (article.publishedAt != null)
                        Text(
                          '· ${DateUtilsFread.formatDate(article.publishedAt, locale: context.l10n.localeName)}',
                          style: AppTypography.monoSmall.copyWith(
                            color: palette.textSecondary,
                          ),
                        ),
                      if (article.readingTime.isNotEmpty)
                        Text(
                          '· ${article.readingTime}',
                          style: AppTypography.monoSmall.copyWith(
                            color: palette.textSecondary,
                          ),
                        ),
                      if (article.isFree)
                        FreadBadge(
                          label: l10n.free,
                          tone: FreadBadgeTone.primary,
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      FreadButton(
                        label: data.hasOfflineCopy
                            ? l10n.updateCopy
                            : l10n.download,
                        onPressed: data.isDownloading
                            ? null
                            : () => context
                                  .read<ArticleCubit>()
                                  .downloadOffline(),
                        icon: TablerIcons.download,
                        variant: FreadButtonVariant.secondary,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      FreadButton(
                        label: l10n.share,
                        onPressed: () => _share(article),
                        icon: TablerIcons.share,
                        variant: FreadButtonVariant.text,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Divider(color: palette.divider),
                  const SizedBox(height: AppSpacing.md),
                  FreadHtmlBody(
                    html: article.html.isNotEmpty
                        ? article.html
                        : article.markdown,
                    palette: palette,
                    fontFamily: fontFamily,
                    fontSize: fontSize,
                    lineHeight: lineHeight,
                    textAlign: textAlign,
                    baseUrl: Uri.tryParse(article.freediumUrl)?.origin,
                    onTapUrl: (url) {
                      final uri = Uri.tryParse(url);
                      if (uri != null && uri.host.contains('medium.com')) {
                        context.router.push(
                          ArticleRoute(args: ArticlePageArgs(target: url)),
                        );
                      } else if (uri != null) {
                        launchUrl(uri, mode: LaunchMode.externalApplication);
                      }
                    },
                    onImageTap: (url) => _openGallery(article, url),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Divider(color: palette.divider),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    '${l10n.source}: ${article.mirrorId} · ${article.cacheStatus.toUpperCase()}',
                    style: AppTypography.monoSmall.copyWith(
                      color: palette.textSecondary,
                    ),
                  ),
                  if (article.url.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.xs),
                    InkWell(
                      onTap: () => _openOriginal(article),
                      child: Text(
                        article.url,
                        style: AppTypography.monoSmall.copyWith(
                          color: palette.link,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DownloadBar extends StatelessWidget {
  const _DownloadBar({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        color: AppColors.surface,
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.xs,
          AppSpacing.md,
          AppSpacing.xs,
        ),
        child: Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.pill),
                child: LinearProgressIndicator(value: progress, minHeight: 4),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              '${(progress * 100).round()}%',
              style: AppTypography.monoSmall,
            ),
          ],
        ),
      ),
    );
  }
}
