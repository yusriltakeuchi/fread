import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/reader_palette.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

class FreadImage extends StatelessWidget {
  const FreadImage({
    super.key,
    this.url,
    this.localPath,
    this.width,
    this.height,
    this.borderRadius = AppRadius.md,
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
        fadeInDuration: const Duration(milliseconds: 180),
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

/// Renders the article HTML using the active reader palette and typography.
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
    final style = TextStyle(
      fontFamily: fontFamily,
      fontSize: fontSize,
      height: lineHeight,
      color: palette.textPrimary,
      letterSpacing: 0.1,
    );

    return HtmlWidget(
      _absolutize(html),
      textStyle: style,
      onTapUrl: (url) {
        onTapUrl?.call(url);
        return true;
      },
      customWidgetBuilder: (element) {
        if (element.localName != 'img' || onImageTap == null) return null;
        var src = element.attributes['src'] ?? '';
        if (src.isEmpty) return null;
        if (src.startsWith('/') && baseUrl != null && baseUrl!.isNotEmpty) {
          src = '${baseUrl!.replaceAll(RegExp(r'/+$'), '')}$src';
        }
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: GestureDetector(
            onTap: () => onImageTap!(src),
            child: FreadImage(
              url: src,
              fit: BoxFit.contain,
              semanticLabel: element.attributes['alt'],
            ),
          ),
        );
      },
      customStylesBuilder: (element) {
        switch (element.localName) {
          case 'h1':
            return {
              'font-size': '${fontSize + 9}px',
              'font-weight': '700',
              'line-height': '1.25',
              'margin': '1.4em 0 0.5em',
              'color': _hex(palette.textPrimary),
            };
          case 'h2':
            return {
              'font-size': '${fontSize + 5}px',
              'font-weight': '700',
              'line-height': '1.3',
              'margin': '1.3em 0 0.45em',
              'color': _hex(palette.textPrimary),
            };
          case 'h3':
            return {
              'font-size': '${fontSize + 2}px',
              'font-weight': '600',
              'line-height': '1.35',
              'margin': '1.2em 0 0.4em',
              'color': _hex(palette.textPrimary),
            };
          case 'p':
            return {
              'margin': '0 0 1.05em',
              'text-align': textAlign == TextAlign.justify ? 'justify' : 'left',
            };
          case 'a':
            return {
              'color': _hex(palette.link),
              'text-decoration': 'underline',
            };
          case 'blockquote':
            return {
              'border-left': '3px solid ${_hex(palette.link)}',
              'margin': '1.2em 0',
              'padding': '0.2em 0 0.2em 1em',
              'color': _hex(palette.textSecondary),
            };
          case 'code':
            return {
              'font-family': 'SpaceMono',
              'background-color': _hex(palette.codeBackground),
              'color': _hex(palette.textPrimary),
              'padding': '0.1em 0.35em',
              'border-radius': '4px',
              'font-size': '${fontSize - 1}px',
            };
          case 'pre':
            return {
              'font-family': 'SpaceMono',
              'background-color': _hex(palette.codeBackground),
              'color': _hex(palette.textPrimary),
              'padding': '12px',
              'border-radius': '10px',
              'overflow-x': 'auto',
              'font-size': '${fontSize - 1}px',
              'line-height': '1.55',
            };
          case 'hr':
            return {
              'border': 'none',
              'border-top': '1px solid ${_hex(palette.divider)}',
              'margin': '2em 0',
            };
          case 'img':
            return {
              'max-width': '100%',
              'height': 'auto',
              'border-radius': '10px',
              'display': 'block',
              'margin': '1.2em auto',
            };
          case 'figcaption':
            return {
              'font-size': '${fontSize - 3}px',
              'color': _hex(palette.textSecondary),
              'text-align': 'center',
              'margin': '0.4em 0 1.2em',
            };
        }
        return null;
      },
    );
  }

  static String _hex(Color color) =>
      '#${color.toARGB32().toRadixString(16).padLeft(8, '0').substring(2)}';
}
