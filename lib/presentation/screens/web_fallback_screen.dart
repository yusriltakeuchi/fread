import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/presentation/widgets/fread_states.dart';
import 'package:fread/routing/route_args.dart';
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
  int _progress = 0;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(AppColors.background)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (value) {
            if (mounted) setState(() => _progress = value);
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

  Future<void> _openExternally() async {
    final uri = Uri.tryParse(widget.args.url);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: context.l10n.back,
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
            tooltip: l10n.openOriginal,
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
                preferredSize: const Size.fromHeight(2),
                child: LinearProgressIndicator(
                  value: _progress <= 0 ? null : _progress / 100,
                  minHeight: 2,
                  backgroundColor: AppColors.border,
                ),
              )
            : null,
      ),
      body: _failed
          ? FreadErrorState(
              message: l10n.webFallbackBody,
              onRetry: () {
                setState(() {
                  _failed = false;
                  _progress = 0;
                });
                _controller.reload();
              },
              secondaryLabel: l10n.openOriginal,
              onSecondary: _openExternally,
            )
          : Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xxs,
                    ),
                    child: WebViewWidget(controller: _controller),
                  ),
                ),
              ],
            ),
    );
  }
}
