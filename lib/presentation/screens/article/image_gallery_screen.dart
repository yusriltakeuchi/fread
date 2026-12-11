import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/design_system/reader_palette.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/presentation/widgets/article/fread_image.dart';
import 'package:fread/presentation/widgets/feedback/fread_states.dart';
import 'package:fread/routing/route_args.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';
import 'package:url_launcher/url_launcher.dart';

@RoutePage()
class ImageGalleryScreen extends StatefulWidget {
  const ImageGalleryScreen({super.key, required this.args});

  final ImageGalleryPageArgs args;

  @override
  State<ImageGalleryScreen> createState() => _ImageGalleryScreenState();
}

class _ImageGalleryScreenState extends State<ImageGalleryScreen> {
  PageController? _controller;
  int _index = 0;
  bool _chromeVisible = true;

  @override
  void initState() {
    super.initState();
    if (widget.args.images.isNotEmpty) {
      _index = widget.args.initialIndex.clamp(0, widget.args.images.length - 1);
      _controller = PageController(initialPage: _index);
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _openOriginal(GalleryImage? image) async {
    if (image == null) return;
    final uri = Uri.tryParse(image.url);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Future<void> _shareImageLink(GalleryImage? image) async {
    if (image == null || image.url.isEmpty) return;
    final text = (image.caption?.isNotEmpty ?? false)
        ? '${image.caption}\n${image.url}'
        : image.url;
    await SharePlus.instance.share(ShareParams(text: text));
  }

  @override
  Widget build(BuildContext context) {
    final images = widget.args.images;
    if (images.isEmpty) {
      return Scaffold(
        backgroundColor: ReaderPalette.oled.background,
        appBar: AppBar(
          leading: IconButton(
            tooltip: context.l10n.close,
            onPressed: () => context.router.maybePop(),
            icon: const Icon(TablerIcons.x, color: AppColors.textPrimary),
          ),
        ),
        body: FreadEmptyState(
          icon: TablerIcons.photo,
          title: context.l10n.noImages,
        ),
      );
    }

    final current = images[_index];
    return Scaffold(
      backgroundColor: ReaderPalette.oled.background,
      body: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: () => setState(() => _chromeVisible = !_chromeVisible),
              child: PageView.builder(
                controller: _controller,
                itemCount: images.length,
                onPageChanged: (index) => setState(() => _index = index),
                itemBuilder: (context, index) {
                  final image = images[index];
                  return InteractiveViewer(
                    minScale: 1,
                    maxScale: 4,
                    child: Center(
                      child: FreadImage(
                        url: image.url,
                        localPath: image.localPath,
                        fit: BoxFit.contain,
                        borderRadius: 0,
                        semanticLabel: image.caption,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          if (_chromeVisible) ...[
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _topBar(context, current),
            ),
            if (current.caption != null && current.caption!.isNotEmpty)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: SafeArea(
                  top: false,
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.lgW,
                      AppSpacing.mdH,
                      AppSpacing.lgW,
                      AppSpacing.lgH,
                    ),
                    color: AppColors.scrim,
                    child: Text(
                      current.caption!,
                      textAlign: TextAlign.center,
                      style: AppTypography.body.copyWith(
                        color: AppColors.textPrimary,
                        fontSize: AppSetting.setFontSize(12.5),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }

  Widget _topBar(BuildContext context, GalleryImage current) {
    final l10n = context.l10n;
    return Container(
      color: AppColors.scrim,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.xsW,
            vertical: AppSpacing.xxsH,
          ),
          child: Row(
            children: [
              IconButton(
                tooltip: l10n.close,
                onPressed: () => context.router.maybePop(),
                icon: const Icon(TablerIcons.x, color: AppColors.textPrimary),
              ),
              const Spacer(),
              Text(
                '${_index + 1} / ${widget.args.images.length}',
                style: AppTypography.monoSmall.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              IconButton(
                tooltip: l10n.shareImageLink,
                onPressed: () => _shareImageLink(current),
                icon: const Icon(
                  TablerIcons.share3,
                  color: AppColors.textPrimary,
                ),
              ),
              IconButton(
                tooltip: l10n.openInBrowser,
                onPressed: () => _openOriginal(current),
                icon: const Icon(
                  TablerIcons.externalLink,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
