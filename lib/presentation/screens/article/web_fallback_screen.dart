import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/library/library_cubit.dart';
import 'package:fread/application/states/library/library_states.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/parsing/url_normalizer.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:fread/presentation/widgets/feedback/fread_states.dart';
import 'package:fread/routing/route_args.dart';
import 'package:fread/routing/router.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

@RoutePage()
class WebFallbackScreen extends StatefulWidget {
  const WebFallbackScreen({super.key, required this.args});

  final WebFallbackPageArgs args;

  @override
  State<WebFallbackScreen> createState() => _WebFallbackScreenState();
}

class _WebFallbackScreenState extends State<WebFallbackScreen> {
  late final WebViewController _controller;
  late final Set<String> _allowedHosts;
  int _progress = 0;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    final initialHost = Uri.tryParse(widget.args.url)?.host.toLowerCase();
    _allowedHosts = {
      for (final source in Endpoint.mirrorCatalog)
        source.displayUrl.toLowerCase(),
      'archive.today',
      if (initialHost != null && initialHost.isNotEmpty) initialHost,
    };

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(AppColors.background)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (value) {
            if (mounted) setState(() => _progress = value);
          },
          onNavigationRequest: (request) {
            final uri = Uri.tryParse(request.url);
            final host = uri?.host.toLowerCase() ?? '';
            if (host.isEmpty || _isAllowedHost(host)) {
              return NavigationDecision.navigate;
            }
            if (request.isMainFrame) {
              _promptExternalNavigation(request.url);
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
          onWebResourceError: (error) {
            if (error.isForMainFrame ?? true) {
              if (mounted) setState(() => _failed = true);
            }
          },
          onPageFinished: (_) {
            if (mounted) setState(() => _progress = 100);
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.args.url));
  }

  bool _isAllowedHost(String host) {
    for (final allowed in _allowedHosts) {
      if (host == allowed || host.endsWith('.$allowed')) return true;
    }
    return false;
  }

  Future<void> _promptExternalNavigation(String url) async {
    if (!mounted) return;
    final confirmed = await showFreadConfirm(
      context,
      title: context.l10n.openInBrowser,
      message: context.l10n.externalHostPrompt,
      confirmLabel: context.l10n.open,
    );
    if (!confirmed) return;
    final uri = Uri.tryParse(url);
    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _openExternally() async {
    final uri = Uri.tryParse(widget.args.url);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canonical = UrlNormalizer.canonicalize(widget.args.url);
    final offlineMatch = context.select<LibraryCubit, String?>((cubit) {
      final list = cubit.state.when(
        initial: (d) => d.offline,
        loading: (d) => d.offline,
        loaded: (d) => d.offline,
        empty: (d) => d.offline,
        failure: (_, d) => d.offline,
      );
      for (final item in list) {
        if (canonical.isNotEmpty &&
            (item.canonicalUrl == canonical ||
                widget.args.url.contains(item.slug))) {
          return item.canonicalUrl;
        }
      }
      return null;
    });

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: l10n.back,
          onPressed: () => context.router.maybePop(),
          icon: const Icon(TablerIcons.arrowLeft),
        ),
        title: Text(
          widget.args.title ?? l10n.webFallback,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            tooltip: l10n.openInBrowser,
            onPressed: _openExternally,
            icon: const Icon(TablerIcons.externalLink),
          ),
          IconButton(
            tooltip: l10n.retry,
            onPressed: () {
              setState(() {
                _failed = false;
                _progress = 0;
              });
              _controller.reload();
            },
            icon: const Icon(TablerIcons.refresh),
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
      body: Column(
        children: [
          if (offlineMatch != null)
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.screenHorizontalW,
                AppSpacing.xsH,
                AppSpacing.screenHorizontalW,
                0,
              ),
              child: FreadBanner(
                icon: TablerIcons.cloudOff,
                message: l10n.offlineCopy,
                actionLabel: l10n.readOfflineCopy,
                onAction: () => context.router.replace(
                  ArticleRoute(
                    args: ArticlePageArgs(
                      target: offlineMatch,
                      offlineOnly: true,
                    ),
                  ),
                ),
              ),
            ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.screenHorizontalW,
              AppSpacing.xsH,
              AppSpacing.screenHorizontalW,
              AppSpacing.xsH,
            ),
            child: FreadBanner(
              icon: TablerIcons.world,
              message: l10n.webFallbackBody,
            ),
          ),
          Expanded(
            child: _failed
                ? FreadErrorState(
                    message: l10n.webFallbackBody,
                    onRetry: () {
                      setState(() {
                        _failed = false;
                        _progress = 0;
                      });
                      _controller.reload();
                    },
                    secondaryLabel: l10n.openInBrowser,
                    onSecondary: _openExternally,
                  )
                : WebViewWidget(controller: _controller),
          ),
        ],
      ),
    );
  }
}
