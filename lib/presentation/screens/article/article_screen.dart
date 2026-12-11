import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/article/article_cubit.dart';
import 'package:fread/application/cubits/library/library_cubit.dart';
import 'package:fread/application/cubits/mirror/mirror_cubit.dart';
import 'package:fread/application/cubits/settings/reader_settings_cubit.dart';
import 'package:fread/application/states/article/article_states.dart';
import 'package:fread/config/app_config.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/design_system/reader_palette.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/extensions/state_ext.dart';
import 'package:fread/core/networks/failure.dart';
import 'package:fread/core/parsing/url_normalizer.dart';
import 'package:fread/core/utils/date_utils.dart';
import 'package:fread/domain/entities/article/article_entities.dart';
import 'package:fread/domain/entities/settings/settings_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/injection/injector.dart';
import 'package:fread/presentation/widgets/article/fread_image.dart';
import 'package:fread/presentation/widgets/article/quick_reader_appearance_sheet.dart';
import 'package:fread/presentation/widgets/common/fread_badge.dart';
import 'package:fread/presentation/widgets/common/fread_controls.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:fread/presentation/widgets/feedback/fread_states.dart';
import 'package:fread/routing/route_args.dart';
import 'package:fread/routing/router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';
import 'package:url_launcher/url_launcher.dart';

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
  final _progressNotifier = ValueNotifier<double>(0);
  final Map<String, GlobalKey> _headingKeys = {};
  ScaffoldFeatureController<SnackBar, SnackBarClosedReason>?
  _resumeSnackController;
  bool _autoDownloaded = false;
  bool _resumePromptShown = false;
  bool _librarySynced = false;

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
    _resumeSnackController?.close();
    _resumeSnackController = null;
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _progressNotifier.dispose();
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
    _progressNotifier.value = fraction;
    context.read<ArticleCubit>().scheduleProgressSave(fraction);
  }

  void _offerResumeIfNeeded(double? resume) {
    if (_resumePromptShown || resume == null) return;
    if (resume < 0.05 || resume > 0.95) return;
    _resumePromptShown = true;
    final percent = (resume * 100).round();
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _resumeSnackController = showFreadSnackBar(
        context,
        context.l10n.resumeFrom(percent),
        duration: const Duration(seconds: 5),
        actionLabel: context.l10n.resumeAction,
        onAction: () {
          if (!_scrollController.hasClients) return;
          final targetOffset =
              (_scrollController.position.maxScrollExtent * resume).clamp(
                0.0,
                _scrollController.position.maxScrollExtent,
              );
          if (reduceMotion) {
            _scrollController.jumpTo(targetOffset);
          } else {
            _scrollController.animateTo(
              targetOffset,
              duration: AppDurations.normal,
              curve: Curves.easeOut,
            );
          }
        },
      );
      _resumeSnackController?.closed.whenComplete(() {
        _resumeSnackController = null;
      });
    });
  }

  void _syncHeadingKeys(ArticleEntity article) {
    for (final entry in article.tableOfContents) {
      _headingKeys.putIfAbsent(entry.id, GlobalKey.new);
    }
  }

  void _jumpToHeading(String id) {
    final key = _headingKeys[id];
    final targetContext = key?.currentContext;
    if (targetContext == null) return;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    Scrollable.ensureVisible(
      targetContext,
      duration: reduceMotion ? Duration.zero : AppDurations.normal,
      curve: Curves.easeOut,
      alignment: 0.05,
    );
  }

  void _openGallery(
    ArticleEntity article,
    String tappedUrl, {
    String? coverLocal,
  }) {
    final galleryArgs = buildArticleGalleryArgs(
      article,
      tappedUrl: tappedUrl,
      coverLocal: coverLocal,
    );
    if (galleryArgs.images.isEmpty) return;
    context.router.push(ImageGalleryRoute(args: galleryArgs));
  }

  Future<void> _showShareSheet(ArticleEntity article) async {
    final l10n = context.l10n;
    final originalUrl = article.url.isNotEmpty
        ? article.url
        : article.freediumUrl;
    final mirrorUrl = article.freediumUrl;

    await showFreadSheet<void>(
      context,
      title: l10n.share,
      children: [
        FreadSheetAction(
          icon: TablerIcons.share3,
          label: l10n.shareOriginal,
          onTap: () {
            Navigator.of(context).pop();
            SharePlus.instance.share(
              ShareParams(text: originalUrl, subject: article.title),
            );
          },
        ),
        if (mirrorUrl.isNotEmpty && mirrorUrl != originalUrl)
          FreadSheetAction(
            icon: TablerIcons.server,
            label: l10n.shareMirror,
            onTap: () {
              Navigator.of(context).pop();
              SharePlus.instance.share(
                ShareParams(text: mirrorUrl, subject: article.title),
              );
            },
          ),
        FreadSheetAction(
          icon: TablerIcons.copy,
          label: l10n.copyLink,
          onTap: () {
            Navigator.of(context).pop();
            _copyText(originalUrl, l10n.linkCopied);
          },
        ),
        if (mirrorUrl.isNotEmpty && mirrorUrl != originalUrl)
          FreadSheetAction(
            icon: TablerIcons.copy,
            label: l10n.copyMirrorLink,
            onTap: () {
              Navigator.of(context).pop();
              _copyText(mirrorUrl, l10n.linkCopied);
            },
          ),
      ],
    );
  }

  Future<void> _showDownloadSheet(ArticleData data) async {
    final l10n = context.l10n;
    final cubit = context.read<ArticleCubit>();
    var fullSize = false;
    await showFreadCustomSheet<void>(
      context,
      title: data.hasOfflineCopy ? l10n.updateCopy : l10n.download,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setSheetState) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.fullSizeImages, style: AppTypography.body),
              value: fullSize,
              onChanged: (value) => setSheetState(() => fullSize = value),
            ),
            Space.h(AppSpacing.md),
            FreadButton(
              label: data.hasOfflineCopy ? l10n.updateCopy : l10n.download,
              expand: true,
              onPressed: () {
                Navigator.of(sheetContext).pop();
                cubit.downloadOffline(fullSizeImages: fullSize);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showExportSheet() async {
    final l10n = context.l10n;
    final cubit = context.read<ArticleCubit>();
    var includeMetadata = false;

    await showFreadCustomSheet<void>(
      context,
      title: l10n.export,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setSheetState) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.includeMetadata, style: AppTypography.body),
              value: includeMetadata,
              onChanged: (value) =>
                  setSheetState(() => includeMetadata = value),
            ),
            const Divider(height: 1),
            FreadSheetAction(
              icon: TablerIcons.markdown,
              label: l10n.copyMarkdown,
              onTap: () {
                Navigator.of(sheetContext).pop();
                final text = cubit.exportMarkdown(
                  includeImages: true,
                  includeMetadata: includeMetadata,
                );
                if (text != null) _copyText(text, l10n.copied);
              },
            ),
            FreadSheetAction(
              icon: TablerIcons.fileText,
              label: l10n.copyMarkdownNoImages,
              onTap: () {
                Navigator.of(sheetContext).pop();
                final text = cubit.exportMarkdown(
                  includeImages: false,
                  includeMetadata: includeMetadata,
                );
                if (text != null) _copyText(text, l10n.copied);
              },
            ),
            FreadSheetAction(
              icon: TablerIcons.alignLeft,
              label: l10n.copyPlainText,
              onTap: () {
                Navigator.of(sheetContext).pop();
                final text = cubit.exportPlainText();
                if (text != null) _copyText(text, l10n.copied);
              },
            ),
            FreadSheetAction(
              icon: TablerIcons.code,
              label: l10n.copyHtml,
              onTap: () {
                Navigator.of(sheetContext).pop();
                final text = cubit.exportHtml();
                if (text != null) _copyText(text, l10n.copied);
              },
            ),
            FreadSheetAction(
              icon: TablerIcons.share3,
              label: l10n.shareMarkdownFile,
              onTap: () async {
                Navigator.of(sheetContext).pop();
                final file = await cubit.writeExportFile(
                  html: false,
                  includeImages: true,
                  includeMetadata: includeMetadata,
                );
                if (file != null) {
                  await SharePlus.instance.share(
                    ShareParams(files: [XFile(file.path)]),
                  );
                }
              },
            ),
            FreadSheetAction(
              icon: TablerIcons.share3,
              label: l10n.shareHtmlFile,
              onTap: () async {
                Navigator.of(sheetContext).pop();
                final file = await cubit.writeExportFile(html: true);
                if (file != null) {
                  await SharePlus.instance.share(
                    ShareParams(files: [XFile(file.path)]),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _copyText(String text, String feedback) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    showFreadSnackBar(context, feedback);
  }

  Future<void> _copyDiagnostics(Failure? failure) async {
    final mirrorData = context.read<MirrorCubit>().state.current;
    final summary = [
      'fread v${AppConfig.version}+${AppConfig.buildNumber}',
      'preferred_mirror: ${mirrorData.preferredId ?? 'auto'}',
      'error_code: ${failure?.code.name ?? 'none'}',
      'status_code: ${failure?.statusCode ?? '-'}',
    ].join('\n');
    await _copyText(summary, context.l10n.diagnosticsCopied);
  }

  Future<void> _openExternal(String raw) async {
    final uri = Uri.tryParse(raw);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Future<void> _handleArticleLinkTap(String rawUrl, ArticleEntity article) async {
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) return;

    if (trimmed.startsWith('#')) {
      final headingId = trimmed.substring(1);
      if (headingId.isNotEmpty) _jumpToHeading(headingId);
      return;
    }

    var resolved = trimmed;
    final parsedInitial = Uri.tryParse(resolved);
    if (parsedInitial != null && !parsedInitial.hasScheme) {
      final base = Uri.tryParse(
        article.freediumUrl.isNotEmpty ? article.freediumUrl : article.url,
      );
      if (base != null && base.hasScheme) {
        resolved = base.resolveUri(parsedInitial).toString();
      }
    }

    final uri = Uri.tryParse(resolved);
    if (uri == null || !uri.hasScheme) return;

    final scheme = uri.scheme.toLowerCase();
    if (scheme != 'http' && scheme != 'https') {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
      return;
    }

    if (!mounted) return;
    if (UrlNormalizer.isMediumArticleUrl(resolved)) {
      final target = UrlNormalizer.extractArticleTarget(resolved);
      await context.router.push(
        ArticleRoute(args: ArticlePageArgs(target: target)),
      );
      return;
    }

    await context.router.push(
      InAppBrowserRoute(args: InAppBrowserPageArgs(url: resolved)),
    );
  }

  void _showMore(ArticleData data, bool isOffline) {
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
          enabled: !isOffline && !data.isDownloading,
          disabledTooltip: isOffline ? l10n.offlineActionUnavailable : null,
          onTap: () {
            Navigator.of(context).pop();
            _showDownloadSheet(data);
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
          icon: TablerIcons.share3,
          label: l10n.share,
          onTap: () {
            Navigator.of(context).pop();
            _showShareSheet(article);
          },
        ),
        FreadSheetAction(
          icon: TablerIcons.fileExport,
          label: l10n.export,
          onTap: () {
            Navigator.of(context).pop();
            _showExportSheet();
          },
        ),
        FreadSheetAction(
          icon: TablerIcons.externalLink,
          label: l10n.openOriginal,
          enabled: !isOffline,
          disabledTooltip: isOffline ? l10n.offlineActionUnavailable : null,
          onTap: () {
            Navigator.of(context).pop();
            _openExternal(
              article.url.isNotEmpty ? article.url : article.freediumUrl,
            );
          },
        ),
        if (article.freediumUrl.isNotEmpty)
          FreadSheetAction(
            icon: TablerIcons.world,
            label: l10n.openInMirror,
            enabled: !isOffline,
            disabledTooltip: isOffline ? l10n.offlineActionUnavailable : null,
            onTap: () {
              Navigator.of(context).pop();
              _openExternal(article.freediumUrl);
            },
          ),
        if (data.canTryAnotherMirror && !isOffline)
          FreadSheetAction(
            icon: TablerIcons.server,
            label: l10n.tryAnotherMirror,
            onTap: () {
              Navigator.of(context).pop();
              cubit.tryAnotherMirror();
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
          InkWell(
            borderRadius: AppRadius.smallRadius,
            onTap: () {
              Navigator.of(context).pop();
              _jumpToHeading(entry.id);
            },
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: AppSetting.setHeight(44).clamp(44.0, 52.0),
              ),
              child: Padding(
                padding: EdgeInsets.only(
                  left: AppSetting.setWidth((entry.level - 2).clamp(0, 3) * 12.0),
                  top: AppSpacing.xsH,
                  bottom: AppSpacing.xsH,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    entry.label,
                    style: AppTypography.body.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final prefs = context.watch<ReaderSettingsCubit>().state.current;
    final palette = ReaderPalette.resolve(
      prefs.themeMode,
      MediaQuery.platformBrightnessOf(context),
    );

    return BlocConsumer<ArticleCubit, ArticleState>(
      listenWhen: (previous, current) => previous != current,
      listener: (context, articleState) {
        final data = articleState.current;
        final isLoaded = articleState.maybeWhen(
          loaded: (_) => true,
          offline: (_) => true,
          orElse: () => false,
        );
        articleState.maybeWhen(
          failure: (failure, _) =>
              showFreadSnackBar(context, context.failureMessage(failure)),
          orElse: () {},
        );
        final actionError = data.errorMessage;
        if (actionError != null) {
          showFreadSnackBar(context, actionError);
          context.read<ArticleCubit>().dismissError();
        }
        if (isLoaded) {
          if (data.article != null) _syncHeadingKeys(data.article!);
          _offerResumeIfNeeded(data.resumeProgress);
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
        final data = articleState.current;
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
          appBar: _appBar(context, data, isLoading, isOffline, prefs),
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
              ? _DownloadBar(
                  progress: data.downloadProgress,
                  onCancel: () => context.read<ArticleCubit>().cancelDownload(),
                )
              : null,
        );
      },
    );
  }

  PreferredSizeWidget _appBar(
    BuildContext context,
    ArticleData data,
    bool isLoading,
    bool isOffline,
    ReaderPreferencesEntity prefs,
  ) {
    final article = data.article;
    final l10n = context.l10n;
    return AppBar(
      backgroundColor: AppColors.background,
      leading: IconButton(
        tooltip: l10n.back,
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
            onPressed: () => _showMore(data, isOffline),
            icon: const Icon(TablerIcons.dots),
          ),
      ],
      bottom: article != null && !isLoading && prefs.showProgress
          ? PreferredSize(
              preferredSize: Size.fromHeight(AppSetting.setHeight(2)),
              child: ValueListenableBuilder<double>(
                valueListenable: _progressNotifier,
                builder: (_, progress, _) => LinearProgressIndicator(
                  value: progress,
                  minHeight: AppSetting.setHeight(2),
                  backgroundColor: AppColors.border,
                ),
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
    if (article == null) {
      if (!isLoading) {
        final isRateLimited =
            failure?.code == ErrorCode.rateLimited &&
            data.rateLimitSecondsRemaining > 0;
        final isParseError = failure?.code == ErrorCode.parseFailed;
        final webUrl = data.webFallbackUrl;
        return FreadErrorState(
          message: failure == null
              ? l10n.errorUnknown
              : context.failureMessage(failure),
          retryLabel: isRateLimited
              ? l10n.rateLimitWait(data.rateLimitSecondsRemaining)
              : l10n.retry,
          retryDisabled: isRateLimited,
          onRetry: () => context.read<ArticleCubit>().load(
            target: widget.args.target,
            card: widget.args.card,
            offlineOnly: widget.args.offlineOnly,
            source: widget.args.source,
            refresh: true,
          ),
          secondaryLabel: data.canTryAnotherMirror
              ? l10n.tryAnotherMirror
              : (webUrl != null ? l10n.openInWebView : null),
          onSecondary: data.canTryAnotherMirror
              ? () => context.read<ArticleCubit>().tryAnotherMirror()
              : (webUrl != null
                    ? () => context.router.push(
                        WebFallbackRoute(
                          args: WebFallbackPageArgs(
                            url: webUrl,
                            title: widget.args.card?.title,
                          ),
                        ),
                      )
                    : null),
          tertiaryLabel: isParseError
              ? l10n.diagnostics
              : (data.canTryAnotherMirror && webUrl != null
                    ? l10n.openInWebView
                    : null),
          onTertiary: isParseError
              ? () => _copyDiagnostics(failure)
              : (data.canTryAnotherMirror && webUrl != null
                    ? () => context.router.push(
                        WebFallbackRoute(
                          args: WebFallbackPageArgs(
                            url: webUrl,
                            title: widget.args.card?.title,
                          ),
                        ),
                      )
                    : null),
        );
      }
      final previewCard = data.card ?? widget.args.card;
      if (previewCard != null) {
        final scaledReaderFont = AppSetting.setFontSize(prefs.fontSize);
        return Container(
          color: palette.background,
          child: ListView(
            padding: EdgeInsets.all(
              AppSetting.setWidth(AppConfig.readerHorizontalPadding),
            ),
            children: [
              Text(
                previewCard.title,
                style: AppTypography.display.copyWith(
                  color: palette.textPrimary,
                  fontSize: FreadReaderScale.title(scaledReaderFont),
                  height: 1.2,
                ),
              ),
              if (previewCard.creator.isNotEmpty) ...[
                Space.h(AppSpacing.xs),
                Text(
                  previewCard.creator,
                  style: AppTypography.bodySecondary.copyWith(
                    color: palette.textSecondary,
                  ),
                ),
              ],
              Space.h(AppSpacing.xl),
              const FreadSkeleton(height: 16),
              Space.h(AppSpacing.sm),
              const FreadSkeleton(height: 16),
              Space.h(AppSpacing.sm),
              const FreadSkeleton(width: 240, height: 16),
            ],
          ),
        );
      }
      return const FreadLoadingState(count: 3);
    }

    final fontFamily = prefs.fontFamily.assetFamily;
    final titleFamily = prefs.fontFamily == ReaderFontFamily.serif
        ? AppTypography.serifFamily
        : AppTypography.displayFamily;
    final fontSize = prefs.fontSize;
    final lineHeight = prefs.lineHeight;
    final textAlign = prefs.textAlign == ReaderTextAlign.justify
        ? TextAlign.justify
        : TextAlign.start;

    final localImagePaths = <String, String>{};
    String? localCoverPath;
    for (final img in article.images) {
      final local = img.localPath;
      if (local != null && local.isNotEmpty) {
        localImagePaths[img.url] = local;
        if (img.fullUrl.isNotEmpty) localImagePaths[img.fullUrl] = local;
        if (article.imageUrl != null &&
            (img.url == article.imageUrl || img.fullUrl == article.imageUrl)) {
          localCoverPath = local;
        }
      }
    }

    final authorText = article.authors.isEmpty
        ? l10n.unknownAuthor
        : article.authors.join(', ');
    final bylineMeta = <String>[
      if (article.publishedAt != null)
        DateUtilsFread.formatDate(article.publishedAt, locale: l10n.localeName),
      if (article.readingTime.isNotEmpty) article.readingTime,
    ];

    final scaledReaderFont = AppSetting.setFontSize(fontSize);
    final readerPadH = AppSetting.setWidth(AppConfig.readerHorizontalPadding);
    final content = Container(
      color: palette.background,
      child: ListView(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          readerPadH,
          AppSpacing.lgH,
          readerPadH,
          AppSetting.setHeight(80),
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
                  if (isOffline || data.hasOfflineCopy)
                    Padding(
                      padding: EdgeInsets.only(bottom: AppSpacing.smH),
                      child: FreadBadge(
                        label: l10n.offlineCopy,
                        tone: FreadBadgeTone.success,
                        icon: TablerIcons.download,
                      ),
                    ),
                  Text(
                    article.title,
                    style: TextStyle(
                      fontFamily: titleFamily,
                      fontWeight: FontWeight.w700,
                      fontSize: FreadReaderScale.title(scaledReaderFont),
                      height: 1.18,
                      letterSpacing: -0.45,
                      color: palette.textPrimary,
                    ),
                  ),
                  if (article.subtitle.isNotEmpty) ...[
                    Space.h(AppSpacing.sm),
                    Text(
                      article.subtitle,
                      style: TextStyle(
                        fontFamily: fontFamily,
                        fontWeight: FontWeight.w400,
                        fontSize: FreadReaderScale.subtitle(scaledReaderFont),
                        height: 1.45,
                        color: palette.textSecondary,
                      ),
                    ),
                  ],
                  Space.h(AppSpacing.md),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      FreadAvatar(
                        url: article.authorAvatars.firstOrNull,
                        name: authorText,
                        palette: palette,
                      ),
                      Space.w(12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              authorText,
                              style: AppTypography.label.copyWith(
                                color: palette.textPrimary,
                                fontSize: AppSetting.setFontSize(14),
                              ),
                            ),
                            if (bylineMeta.isNotEmpty) ...[
                              Space.h(2),
                              Text(
                                bylineMeta.join(' · '),
                                style: AppTypography.bodySecondary.copyWith(
                                  color: palette.textSecondary,
                                  fontSize: AppSetting.setFontSize(12.5),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                  Space.h(AppSpacing.md),
                  _EditorialActionStrip(
                    palette: palette,
                    isOffline: isOffline,
                    hasOfflineCopy: data.hasOfflineCopy,
                    isDownloading: data.isDownloading,
                    onDownload: () => _showDownloadSheet(data),
                    onShare: () => _showShareSheet(article),
                    onAppearance: () => showQuickReaderAppearanceSheet(
                      context,
                      onOpenFullSettings: () =>
                          context.router.push(const ReaderAppearanceRoute()),
                    ),
                    onOpenOriginal: () => _openExternal(
                      article.url.isNotEmpty
                          ? article.url
                          : article.freediumUrl,
                    ),
                  ),
                  if (article.imageUrl?.isNotEmpty ?? false) ...[
                    Space.h(AppSpacing.lg),
                    GestureDetector(
                      onTap: () => _openGallery(
                        article,
                        article.imageUrl!,
                        coverLocal: localCoverPath,
                      ),
                      child: AspectRatio(
                        aspectRatio: 16 / 9,
                        child: FreadImage(
                          url: localCoverPath == null ? article.imageUrl : null,
                          localPath: localCoverPath,
                          borderRadius: AppRadius.md,
                          semanticLabel: article.title,
                        ),
                      ),
                    ),
                  ],
                  Space.h(AppSpacing.lg),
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
                    localImagePaths: localImagePaths,
                    headingKeys: _headingKeys,
                    onTapUrl: (url) => _handleArticleLinkTap(url, article),
                    onImageTap: (url) => _openGallery(article, url),
                  ),
                  Space.h(AppSpacing.xl),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    // Reader font follows the slider directly; in System mode clamp platform
    // scaling so extreme OS fonts never break headings/layout.
    final media = MediaQuery.of(context);
    final scaler = prefs.themeMode == ReaderThemeMode.system
        ? media.textScaler.clamp(minScaleFactor: 0.85, maxScaleFactor: 1.35)
        : TextScaler.noScaling;
    final scaled = MediaQuery(
      data: media.copyWith(textScaler: scaler),
      child: content,
    );

    if (isOffline) return scaled;
    return RefreshIndicator(
      onRefresh: () => context.read<ArticleCubit>().load(
        target: widget.args.target,
        card: data.card,
        source: widget.args.source,
        refresh: true,
      ),
      child: scaled,
    );
  }
}

/// Quiet, hairline-framed utility strip replacing the bulky 3-button row.
class _EditorialActionStrip extends StatelessWidget {
  const _EditorialActionStrip({
    required this.palette,
    required this.isOffline,
    required this.hasOfflineCopy,
    required this.isDownloading,
    required this.onDownload,
    required this.onShare,
    required this.onAppearance,
    required this.onOpenOriginal,
  });

  final ReaderPalette palette;
  final bool isOffline;
  final bool hasOfflineCopy;
  final bool isDownloading;
  final VoidCallback onDownload;
  final VoidCallback onShare;
  final VoidCallback onAppearance;
  final VoidCallback onOpenOriginal;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final muted = palette.textSecondary;
    final disabled = muted.withValues(alpha: 0.35);

    return Container(
      height: AppSetting.setHeight(44).clamp(44.0, 52.0),
      decoration: BoxDecoration(
        border: Border.symmetric(
          horizontal: BorderSide(color: palette.divider),
        ),
      ),
      child: Row(
        children: [
          _StripIconButton(
            icon: hasOfflineCopy
                ? TablerIcons.circleCheck
                : TablerIcons.download,
            tooltip: isOffline
                ? l10n.offlineActionUnavailable
                : (hasOfflineCopy ? l10n.updateCopy : l10n.download),
            color: isOffline || isDownloading
                ? disabled
                : (hasOfflineCopy ? palette.link : muted),
            onPressed: isOffline || isDownloading ? null : onDownload,
          ),
          _StripIconButton(
            icon: TablerIcons.share3,
            tooltip: l10n.share,
            color: muted,
            onPressed: onShare,
          ),
          _StripIconButton(
            icon: TablerIcons.externalLink,
            tooltip: isOffline
                ? l10n.offlineActionUnavailable
                : l10n.openOriginal,
            color: isOffline ? disabled : muted,
            onPressed: isOffline ? null : onOpenOriginal,
          ),
          const Spacer(),
          Semantics(
            button: true,
            label: l10n.appearance,
            child: InkWell(
              onTap: onAppearance,
              borderRadius: AppRadius.smallRadius,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSetting.setWidth(10),
                  vertical: AppSpacing.xsH,
                ),
                child: Text(
                  'Aa',
                  style: TextStyle(
                    fontFamily: AppTypography.displayFamily,
                    fontSize: AppSetting.setFontSize(15),
                    fontWeight: FontWeight.w600,
                    color: palette.textPrimary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StripIconButton extends StatelessWidget {
  const _StripIconButton({
    required this.icon,
    required this.tooltip,
    required this.color,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final Color color;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final hitSize = AppSetting.setHeight(44).clamp(44.0, 52.0);
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon, size: AppSetting.setWidth(19), color: color),
      visualDensity: VisualDensity.compact,
      constraints: BoxConstraints(minWidth: hitSize, minHeight: hitSize),
    );
  }
}

class _DownloadBar extends StatelessWidget {
  const _DownloadBar({required this.progress, required this.onCancel});

  final double progress;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        color: AppColors.surface,
        padding: EdgeInsets.fromLTRB(
          AppSpacing.mdW,
          AppSpacing.xsH,
          AppSpacing.smW,
          AppSpacing.xsH,
        ),
        child: Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: AppRadius.pillRadius,
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: AppSetting.setHeight(4),
                ),
              ),
            ),
            Space.w(AppSpacing.sm),
            Text(
              '${(progress * 100).round()}%',
              style: AppTypography.monoSmall,
            ),
            IconButton(
              tooltip: context.l10n.cancel,
              onPressed: onCancel,
              icon: Icon(TablerIcons.x, size: AppSetting.setWidth(16)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Builds deduplicated [ImageGalleryPageArgs] for an article and resolves the
/// matching [ImageGalleryPageArgs.initialIndex] against `url`, `fullUrl`
/// (`data-zoom-src`), `localPath`, and normalized Medium/Freedium asset IDs.
ImageGalleryPageArgs buildArticleGalleryArgs(
  ArticleEntity article, {
  required String tappedUrl,
  String? coverLocal,
}) {
  final entries = <_GalleryEntry>[];

  final cover = article.imageUrl;
  if (cover != null && cover.isNotEmpty) {
    final coverExact = _exactKeys(cover, localPath: coverLocal);
    final coverAsset = _assetKey(cover);
    final duplicatedInBody = article.images.any((img) {
      final imgExact = _exactKeys(
        img.url,
        fullUrl: img.fullUrl,
        localPath: img.localPath,
      );
      if (imgExact.any(coverExact.contains)) return true;
      return coverAsset.isNotEmpty &&
          (_assetKey(img.url) == coverAsset ||
              _assetKey(img.fullUrl) == coverAsset);
    });
    if (!duplicatedInBody) {
      entries.add(
        _GalleryEntry(
          image: GalleryImage(
            url: cover,
            localPath: coverLocal,
            caption: article.title,
          ),
          exactKeys: coverExact,
          assetKeys: {if (coverAsset.isNotEmpty) coverAsset},
        ),
      );
    }
  }

  for (final img in article.images) {
    final displayUrl = img.fullUrl.isNotEmpty ? img.fullUrl : img.url;
    final caption = img.caption.isNotEmpty ? img.caption : img.alt;
    final urlAsset = _assetKey(img.url);
    final fullAsset = _assetKey(img.fullUrl);
    entries.add(
      _GalleryEntry(
        image: GalleryImage(
          url: displayUrl,
          localPath: img.localPath,
          caption: caption,
        ),
        exactKeys: _exactKeys(
          img.url,
          fullUrl: img.fullUrl,
          localPath: img.localPath,
        ),
        assetKeys: {
          if (urlAsset.isNotEmpty) urlAsset,
          if (fullAsset.isNotEmpty) fullAsset,
        },
      ),
    );
  }

  final images = entries.map((e) => e.image).toList();
  if (images.isEmpty) {
    return const ImageGalleryPageArgs(images: [], initialIndex: 0);
  }

  final tappedExact = _exactKeys(tappedUrl, localPath: tappedUrl);
  var index = entries.indexWhere(
    (entry) => entry.exactKeys.any(tappedExact.contains),
  );
  if (index < 0) {
    final tappedAsset = _assetKey(tappedUrl);
    if (tappedAsset.isNotEmpty) {
      index = entries.indexWhere((entry) => entry.assetKeys.contains(tappedAsset));
    }
  }
  if (index < 0) index = 0;

  return ImageGalleryPageArgs(images: images, initialIndex: index);
}

class _GalleryEntry {
  const _GalleryEntry({
    required this.image,
    required this.exactKeys,
    required this.assetKeys,
  });

  final GalleryImage image;
  final Set<String> exactKeys;
  final Set<String> assetKeys;
}

Set<String> _exactKeys(String url, {String? fullUrl, String? localPath}) {
  final keys = <String>{};
  for (final raw in [url, fullUrl]) {
    if (raw == null || raw.trim().isEmpty) continue;
    final normalized = _normalizeGalleryUrl(raw);
    if (normalized.isNotEmpty) keys.add(normalized);
  }
  if (localPath != null && localPath.trim().isNotEmpty) {
    keys.add(localPath.trim());
  }
  return keys;
}

String _normalizeGalleryUrl(String raw) {
  final clean = raw.trim().replaceAll('&amp;', '&');
  final uri = Uri.tryParse(clean);
  if (uri == null) return clean;
  return uri.replace(query: '', fragment: '').toString();
}

String _assetKey(String raw) {
  final normalized = _normalizeGalleryUrl(raw);
  if (normalized.isEmpty) return '';
  final uri = Uri.tryParse(normalized);
  var path = uri?.path ?? normalized;
  if (path.isEmpty) return '';
  // Strip Freedium /img/medium/<width>/ or Medium /v2/resize:fit:<width>/ prefixes
  // so thumbnail src and high-res zoom URLs resolve to the same asset identity.
  path = path.replaceFirst(RegExp(r'^/img/medium/\d+/'), '');
  path = path.replaceFirst(RegExp(r'^/v2/resize:[^/]+/'), '');
  return path.replaceFirst(RegExp(r'^/+'), '').toLowerCase();
}
