import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/parsing/url_normalizer.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:fread/presentation/widgets/feedback/fread_states.dart';
import 'package:fread/routing/route_args.dart';
import 'package:fread/routing/router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

@RoutePage()
class InAppBrowserScreen extends StatefulWidget {
  const InAppBrowserScreen({super.key, required this.args});

  final InAppBrowserPageArgs args;

  @override
  State<InAppBrowserScreen> createState() => _InAppBrowserScreenState();
}

class _InAppBrowserScreenState extends State<InAppBrowserScreen> {
  late final WebViewController _controller;
  late String _currentUrl;
  String? _pageTitle;
  int _progress = 0;
  bool _failed = false;
  bool _canGoBack = false;
  bool _canGoForward = false;
  bool _hasFinishedAnyPage = false;
  bool _redirectingToArticle = false;

  @override
  void initState() {
    super.initState();
    _currentUrl = widget.args.url;
    _pageTitle = widget.args.title;

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(AppColors.background)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (value) {
            if (mounted) setState(() => _progress = value);
          },
          onPageStarted: (url) {
            if (!mounted) return;
            setState(() {
              _currentUrl = url;
              _failed = false;
            });
          },
          onNavigationRequest: (request) {
            final uri = Uri.tryParse(request.url);
            if (uri == null) return NavigationDecision.navigate;

            final scheme = uri.scheme.toLowerCase();
            if (scheme != 'http' && scheme != 'https') {
              if (request.isMainFrame &&
                  scheme != 'about' &&
                  scheme != 'data' &&
                  scheme != 'blob') {
                launchUrl(uri, mode: LaunchMode.externalApplication);
                return NavigationDecision.prevent;
              }
              return NavigationDecision.navigate;
            }

            if (request.isMainFrame &&
                widget.args.interceptMediumArticles &&
                UrlNormalizer.isMediumArticleUrl(request.url)) {
              _openMediumArticle(request.url);
              return NavigationDecision.prevent;
            }

            return NavigationDecision.navigate;
          },
          onWebResourceError: (error) {
            if ((error.isForMainFrame ?? true) && !_redirectingToArticle) {
              if (mounted) {
                setState(() {
                  _failed = true;
                  _progress = 100;
                });
              }
            }
          },
          onPageFinished: (url) async {
            _hasFinishedAnyPage = true;
            final title = await _controller.getTitle();
            final canBack = await _controller.canGoBack();
            final canForward = await _controller.canGoForward();
            if (!mounted) return;
            setState(() {
              _currentUrl = url;
              if (title != null && title.trim().isNotEmpty) {
                _pageTitle = title.trim();
              }
              _canGoBack = canBack;
              _canGoForward = canForward;
              _progress = 100;
            });
          },
        ),
      );

    final initialUri = Uri.tryParse(widget.args.url);
    if (initialUri != null) {
      _controller.loadRequest(initialUri);
    } else {
      _failed = true;
    }
  }

  void _openMediumArticle(String rawUrl) {
    if (_redirectingToArticle || !mounted) return;
    _redirectingToArticle = true;
    final target = UrlNormalizer.extractArticleTarget(rawUrl);
    final route = ArticleRoute(args: ArticlePageArgs(target: target));
    if (!_hasFinishedAnyPage) {
      // Immediate redirect (e.g. link.medium.com or shortener): replace so Back
      // returns directly to the previous article instead of bouncing back.
      context.router.replace(route);
    } else {
      context.router.push(route).whenComplete(() {
        if (mounted) _redirectingToArticle = false;
      });
    }
  }

  Future<void> _reload() async {
    setState(() {
      _failed = false;
      _progress = 0;
    });
    await _controller.reload();
  }

  Future<void> _goBack() async {
    if (await _controller.canGoBack()) {
      await _controller.goBack();
      await _syncHistory();
    }
  }

  Future<void> _goForward() async {
    if (await _controller.canGoForward()) {
      await _controller.goForward();
      await _syncHistory();
    }
  }

  Future<void> _syncHistory() async {
    final canBack = await _controller.canGoBack();
    final canForward = await _controller.canGoForward();
    if (!mounted) return;
    setState(() {
      _canGoBack = canBack;
      _canGoForward = canForward;
    });
  }

  Future<void> _copyLink() async {
    await Clipboard.setData(ClipboardData(text: _currentUrl));
    if (!mounted) return;
    showFreadSnackBar(context, context.l10n.linkCopied);
  }

  Future<void> _shareLink() async {
    await SharePlus.instance.share(
      ShareParams(text: _currentUrl, subject: _pageTitle),
    );
  }

  Future<void> _openExternally() async {
    final uri = Uri.tryParse(_currentUrl);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  void _showMore() {
    final l10n = context.l10n;
    showFreadSheet<void>(
      context,
      title: l10n.more,
      children: [
        FreadSheetAction(
          icon: TablerIcons.copy,
          label: l10n.copyLink,
          onTap: () {
            Navigator.of(context).pop();
            _copyLink();
          },
        ),
        FreadSheetAction(
          icon: TablerIcons.share3,
          label: l10n.share,
          onTap: () {
            Navigator.of(context).pop();
            _shareLink();
          },
        ),
        FreadSheetAction(
          icon: TablerIcons.externalLink,
          label: l10n.openInBrowser,
          onTap: () {
            Navigator.of(context).pop();
            _openExternally();
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final parsed = Uri.tryParse(_currentUrl);
    final hostLabel = (parsed != null && parsed.host.isNotEmpty)
        ? (parsed.hasPort ? '${parsed.host}:${parsed.port}' : parsed.host)
        : _currentUrl;
    final isHttps = parsed?.scheme.toLowerCase() == 'https';
    final displayTitle = (_pageTitle != null && _pageTitle!.isNotEmpty)
        ? _pageTitle!
        : (hostLabel.isNotEmpty ? hostLabel : l10n.inAppBrowser);
    final navHitSize = AppSetting.setHeight(44).clamp(44.0, 52.0);

    return PopScope(
      canPop: !_canGoBack,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _canGoBack) {
          _goBack();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: l10n.close,
            onPressed: () => context.router.maybePop(),
            icon: const Icon(TablerIcons.x),
          ),
          titleSpacing: 0,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                displayTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.label.copyWith(
                  fontSize: AppSetting.setFontSize(14),
                ),
              ),
              Space.h(2),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isHttps) ...[
                    Icon(
                      TablerIcons.lock,
                      size: AppSetting.setWidth(11),
                      color: AppColors.textTertiary,
                    ),
                    Space.w(4),
                  ],
                  Flexible(
                    child: Text(
                      hostLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.monoSmall,
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: l10n.more,
              onPressed: _showMore,
              icon: const Icon(TablerIcons.dots),
            ),
          ],
          bottom: _progress < 100
              ? PreferredSize(
                  preferredSize: Size.fromHeight(AppSetting.setHeight(2)),
                  child: LinearProgressIndicator(
                    value: _progress <= 0 ? null : _progress / 100,
                    minHeight: AppSetting.setHeight(2),
                    backgroundColor: AppColors.border,
                  ),
                )
              : null,
        ),
        body: _failed
            ? FreadErrorState(
                message: l10n.pageLoadError,
                onRetry: _reload,
                secondaryLabel: l10n.openInBrowser,
                onSecondary: _openExternally,
              )
            : WebViewWidget(controller: _controller),
        bottomNavigationBar: SafeArea(
          top: false,
          child: Container(
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.smW,
              vertical: AppSpacing.xxsH,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  tooltip: l10n.back,
                  onPressed: _canGoBack ? _goBack : null,
                  constraints: BoxConstraints(
                    minWidth: navHitSize,
                    minHeight: navHitSize,
                  ),
                  icon: Icon(
                    TablerIcons.chevronLeft,
                    size: AppSetting.setWidth(20),
                  ),
                ),
                IconButton(
                  tooltip: l10n.forward,
                  onPressed: _canGoForward ? _goForward : null,
                  constraints: BoxConstraints(
                    minWidth: navHitSize,
                    minHeight: navHitSize,
                  ),
                  icon: Icon(
                    TablerIcons.chevronRight,
                    size: AppSetting.setWidth(20),
                  ),
                ),
                IconButton(
                  tooltip: l10n.retry,
                  onPressed: _reload,
                  constraints: BoxConstraints(
                    minWidth: navHitSize,
                    minHeight: navHitSize,
                  ),
                  icon: Icon(
                    TablerIcons.refresh,
                    size: AppSetting.setWidth(18),
                  ),
                ),
                IconButton(
                  tooltip: l10n.share,
                  onPressed: _shareLink,
                  constraints: BoxConstraints(
                    minWidth: navHitSize,
                    minHeight: navHitSize,
                  ),
                  icon: Icon(
                    TablerIcons.share3,
                    size: AppSetting.setWidth(18),
                  ),
                ),
                IconButton(
                  tooltip: l10n.openInBrowser,
                  onPressed: _openExternally,
                  constraints: BoxConstraints(
                    minWidth: navHitSize,
                    minHeight: navHitSize,
                  ),
                  icon: Icon(
                    TablerIcons.externalLink,
                    size: AppSetting.setWidth(18),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
