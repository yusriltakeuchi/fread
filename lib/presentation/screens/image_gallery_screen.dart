import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/presentation/widgets/fread_image.dart';
import 'package:fread/routing/route_args.dart';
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
  late final PageController _controller;
  late int _index;
  bool _chromeVisible = true;

  @override
  void initState() {
    super.initState();
    _index = widget.args.initialIndex.clamp(0, widget.args.images.length - 1);
    _controller = PageController(initialPage: _index);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final images = widget.args.images;
    final current = images.isEmpty ? null : images[_index];
    return Scaffold(
      backgroundColor: Colors.black,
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
            if (current?.caption != null && current!.caption!.isNotEmpty)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.md,
                    AppSpacing.lg,
                    AppSpacing.xxl,
                  ),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Color(0xCC000000)],
                    ),
                  ),
                  child: Text(
                    current.caption!,
                    textAlign: TextAlign.center,
                    style: AppTypography.body.copyWith(
                      color: Colors.white,
                      fontSize: 12.5,
                    ),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }

  Future<void> _openOriginal(GalleryImage? image) async {
    if (image == null) return;
    final uri = Uri.tryParse(image.url);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Widget _topBar(BuildContext context, GalleryImage? current) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xs,
          vertical: AppSpacing.xxs,
        ),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xCC000000), Colors.transparent],
          ),
        ),
        child: Row(
          children: [
            IconButton(
              tooltip: context.l10n.close,
              onPressed: () => context.router.maybePop(),
              icon: const Icon(TablerIcons.x, color: Colors.white),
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
              tooltip: context.l10n.openOriginal,
              onPressed: () => _openOriginal(current),
              icon: const Icon(TablerIcons.externalLink, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
