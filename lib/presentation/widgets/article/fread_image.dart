import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/reader_palette.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

/// Proportional typographic scale for the article reading surface.
/// Every element scales harmoniously from the user's chosen body [fontSize].
abstract final class FreadReaderScale {
  const FreadReaderScale._();

  static double title(double body) => (body * 1.55).clamp(22.0, 44.0);
  static double subtitle(double body) => (body * 1.08).clamp(15.0, 26.0);
  static double h1(double body) => (body * 1.40).clamp(20.0, 40.0).roundToDouble();
  static double h2(double body) => (body * 1.26).clamp(18.0, 36.0).roundToDouble();
  static double h3(double body) => (body * 1.14).clamp(16.0, 32.0).roundToDouble();
  static double h4(double body) => (body * 1.04).clamp(14.0, 29.0).roundToDouble();
  static double inlineCode(double body) => (body * 0.84).clamp(11.5, 20.0);
  static double codeBlock(double body) => (body * 0.82).clamp(11.5, 19.0);
  static double caption(double body) => (body * 0.78).clamp(11.5, 15.5);
  static int paragraphGap(double body) => (body * 1.15).round();
}

class FreadImage extends StatelessWidget {
  const FreadImage({
    super.key,
    this.url,
    this.localPath,
    this.width,
    this.height,
    this.borderRadius = AppRadius.sm,
    this.fit = BoxFit.cover,
    this.semanticLabel,
  });

  final String? url;
  final String? localPath;
  final double? width;
  final double? height;
  final double borderRadius;
  final BoxFit fit;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(borderRadius);
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    Widget placeholder() => Container(
      width: width,
      height: height,
      color: AppColors.surfaceContainer,
      alignment: Alignment.center,
      child: const Icon(
        TablerIcons.photo,
        size: 20,
        color: AppColors.textTertiary,
      ),
    );

    Widget child;
    if (localPath != null && localPath!.isNotEmpty) {
      child = Image.file(
        File(localPath!),
        width: width,
        height: height,
        fit: fit,
        semanticLabel: semanticLabel,
        errorBuilder: (_, _, _) => placeholder(),
      );
    } else if (url != null && url!.isNotEmpty) {
      child = CachedNetworkImage(
        imageUrl: url!,
        width: width,
        height: height,
        fit: fit,
        fadeInDuration: reduceMotion
            ? Duration.zero
            : const Duration(milliseconds: 180),
        placeholder: (_, _) => placeholder(),
        errorWidget: (_, _, _) => placeholder(),
      );
      if (semanticLabel != null && semanticLabel!.isNotEmpty) {
        child = Semantics(label: semanticLabel, image: true, child: child);
      }
    } else {
      child = placeholder();
    }

    return ClipRRect(borderRadius: radius, child: child);
  }
}

/// Renders the article HTML using the active reader palette and proportional
/// typographic scale.
class FreadHtmlBody extends StatelessWidget {
  const FreadHtmlBody({
    super.key,
    required this.html,
    required this.palette,
    required this.fontFamily,
    required this.fontSize,
    required this.lineHeight,
    this.textAlign = TextAlign.start,
    this.baseUrl,
    this.localImagePaths = const {},
    this.headingKeys = const {},
    this.onTapUrl,
    this.onImageTap,
  });

  final String html;
  final ReaderPalette palette;
  final String fontFamily;
  final double fontSize;
  final double lineHeight;
  final TextAlign textAlign;
  final String? baseUrl;

  /// Map of remote image URL (or relative path) -> absolute on-disk path.
  final Map<String, String> localImagePaths;

  /// Optional GlobalKeys keyed by heading `id` for TOC jump animations.
  final Map<String, GlobalKey> headingKeys;

  final ValueChanged<String>? onTapUrl;
  final ValueChanged<String>? onImageTap;

  String _absolutize(String source) {
    if (baseUrl == null || baseUrl!.isEmpty) return source;
    final base = baseUrl!.replaceAll(RegExp(r'/+$'), '');
    return source.replaceAllMapped(
      RegExp(r'''(src|href)\s*=\s*["']/(?![/])'''),
      (match) => '${match.group(1)}="$base/',
    );
  }

  @override
  Widget build(BuildContext context) {
    // `DESIGN_SYSTEM.md §5.3`: Do not use letter-spacing on body reading text.
    final style = TextStyle(
      fontFamily: fontFamily,
      fontSize: fontSize,
      height: lineHeight,
      color: palette.textPrimary,
    );
    final pGap = FreadReaderScale.paragraphGap(fontSize);
    final h1Px = FreadReaderScale.h1(fontSize);
    final h2Px = FreadReaderScale.h2(fontSize);
    final h3Px = FreadReaderScale.h3(fontSize);
    final h4Px = FreadReaderScale.h4(fontSize);
    final codePx = FreadReaderScale.inlineCode(fontSize).toStringAsFixed(1);
    final prePx = FreadReaderScale.codeBlock(fontSize).toStringAsFixed(1);
    final capPx = FreadReaderScale.caption(fontSize).toStringAsFixed(1);

    return HtmlWidget(
      _absolutize(html),
      textStyle: style,
      onTapUrl: (url) {
        onTapUrl?.call(url);
        return true;
      },
      customWidgetBuilder: (element) {
        final tag = element.localName;
        if ((tag == 'h1' || tag == 'h2' || tag == 'h3') &&
            headingKeys.isNotEmpty) {
          final id = element.attributes['id'];
          final key = id == null ? null : headingKeys[id];
          if (key != null) {
            final size = tag == 'h1'
                ? h1Px
                : tag == 'h2'
                ? h2Px
                : h3Px;
            return Container(
              key: key,
              padding: EdgeInsets.only(
                top: tag == 'h3' ? 24 : 30,
                bottom: tag == 'h3' ? 8 : 10,
              ),
              child: Text(
                element.text.trim(),
                style: TextStyle(
                  fontFamily: fontFamily,
                  fontSize: size,
                  fontWeight: tag == 'h3' ? FontWeight.w600 : FontWeight.w700,
                  height: tag == 'h1' ? 1.24 : 1.28,
                  letterSpacing: tag == 'h3' ? 0 : -0.2,
                  color: palette.textPrimary,
                ),
              ),
            );
          }
        }

        if (tag != 'img') return null;
        var src =
            (element.attributes['src'] ?? element.attributes['data-src'] ?? '')
                .trim();
        if (src.isEmpty || src.toLowerCase().startsWith('data:')) return null;
        if (src.startsWith('/') && baseUrl != null && baseUrl!.isNotEmpty) {
          src = '${baseUrl!.replaceAll(RegExp(r'/+$'), '')}$src';
        }
        final localPath = localImagePaths[src];
        if (onImageTap == null && localPath == null) return null;

        final imageWidget = FreadImage(
          url: localPath == null ? src : null,
          localPath: localPath,
          borderRadius: AppRadius.md,
          fit: BoxFit.contain,
          semanticLabel: element.attributes['alt'],
        );

        return Padding(
          padding: const EdgeInsets.only(top: 20, bottom: 8),
          child: onImageTap == null
              ? imageWidget
              : GestureDetector(
                  onTap: () => onImageTap!(src),
                  child: imageWidget,
                ),
        );
      },
      customStylesBuilder: (element) {
        switch (element.localName) {
          case 'h1':
            return {
              'font-size': '${h1Px.round()}px',
              'font-weight': '700',
              'line-height': '1.24',
              'margin-top': '32px',
              'margin-bottom': '12px',
              'color': _hex(palette.textPrimary),
            };
          case 'h2':
            return {
              'font-size': '${h2Px.round()}px',
              'font-weight': '700',
              'line-height': '1.28',
              'margin-top': '30px',
              'margin-bottom': '10px',
              'color': _hex(palette.textPrimary),
            };
          case 'h3':
            return {
              'font-size': '${h3Px.round()}px',
              'font-weight': '600',
              'line-height': '1.32',
              'margin-top': '26px',
              'margin-bottom': '8px',
              'color': _hex(palette.textPrimary),
            };
          case 'h4':
            return {
              'font-size': '${h4Px.round()}px',
              'font-weight': '600',
              'line-height': '1.35',
              'margin-top': '20px',
              'margin-bottom': '6px',
              'color': _hex(palette.textPrimary),
            };
          case 'p':
            return {
              'margin-top': '0',
              'margin-bottom': '${pGap}px',
              'text-align': textAlign == TextAlign.justify ? 'justify' : 'left',
            };
          case 'ul':
          case 'ol':
            return {
              'margin-top': '0',
              'margin-bottom': '${pGap}px',
              'padding-left': '22px',
            };
          case 'li':
            return {
              'margin-top': '0',
              'margin-bottom': '8px',
              'line-height': '$lineHeight',
            };
          case 'a':
            return {
              'color': _hex(palette.link),
              'text-decoration': 'underline',
            };
          case 'blockquote':
            return {
              'border-left': '3px solid ${_rgba(palette.link, 0.45)}',
              'margin-top': '22px',
              'margin-bottom': '22px',
              'padding': '8px 0 8px 16px',
              'font-style': 'italic',
              'color': _hex(palette.textSecondary),
            };
          case 'code':
            return {
              'font-family': 'SpaceMono',
              'background-color': _hex(palette.codeBackground),
              'color': _hex(palette.textPrimary),
              'padding': '2px 6px',
              'border-radius': '5px',
              'font-size': '${codePx}px',
            };
          case 'pre':
            return {
              'font-family': 'SpaceMono',
              'background-color': _hex(palette.codeBackground),
              'color': _hex(palette.textPrimary),
              'padding': '14px 16px',
              'margin-top': '20px',
              'margin-bottom': '20px',
              'border-radius': '10px',
              'overflow-x': 'auto',
              'font-size': '${prePx}px',
              'line-height': '1.58',
            };
          case 'hr':
            return {
              'border': 'none',
              'border-top': '1px solid ${_hex(palette.divider)}',
              'margin-top': '28px',
              'margin-bottom': '28px',
            };
          case 'figure':
            return {
              'margin-top': '22px',
              'margin-bottom': '22px',
            };
          case 'img':
            return {
              'max-width': '100%',
              'height': 'auto',
              'border-radius': '10px',
              'display': 'block',
              'margin-top': '18px',
              'margin-bottom': '10px',
            };
          case 'figcaption':
            return {
              'font-size': '${capPx}px',
              'line-height': '1.45',
              'color': _hex(palette.textSecondary),
              'text-align': 'center',
              'margin-top': '4px',
              'margin-bottom': '20px',
            };
        }
        return null;
      },
    );
  }

  static String _hex(Color color) =>
      '#${color.toARGB32().toRadixString(16).padLeft(8, '0').substring(2)}';

  static String _rgba(Color color, double alpha) {
    final r = (color.r * 255.0).round() & 0xff;
    final g = (color.g * 255.0).round() & 0xff;
    final b = (color.b * 255.0).round() & 0xff;
    return 'rgba($r, $g, $b, $alpha)';
  }
}
