import 'dart:async';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/design_system/reader_palette.dart';
import 'package:fread/l10n/app_localizations.dart';
import 'package:html/dom.dart' as dom;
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
    final scaledWidth = width == null
        ? null
        : (width!.isFinite ? AppSetting.setWidth(width!) : width);
    final scaledHeight = height == null
        ? null
        : (height!.isFinite ? AppSetting.setHeight(height!) : height);
    final radius = BorderRadius.circular(AppSetting.setRadius(borderRadius));
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    Widget placeholder() => Container(
      width: scaledWidth,
      height: scaledHeight,
      color: AppColors.surfaceContainer,
      alignment: Alignment.center,
      child: Icon(
        TablerIcons.photo,
        size: AppSetting.setWidth(20),
        color: AppColors.textTertiary,
      ),
    );

    Widget child;
    if (localPath != null && localPath!.isNotEmpty) {
      child = Image.file(
        File(localPath!),
        width: scaledWidth,
        height: scaledHeight,
        fit: fit,
        semanticLabel: semanticLabel,
        errorBuilder: (_, _, _) => placeholder(),
      );
    } else if (url != null && url!.isNotEmpty) {
      child = CachedNetworkImage(
        imageUrl: url!,
        width: scaledWidth,
        height: scaledHeight,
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

class FreadAvatar extends StatelessWidget {
  const FreadAvatar({
    super.key,
    this.url,
    required this.name,
    required this.palette,
    this.size = 38,
  });

  final String? url;
  final String name;
  final ReaderPalette palette;
  final double size;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final trimmed = name.trim();
    final initial = trimmed.isNotEmpty ? trimmed[0].toUpperCase() : '';
    final scaledSize = AppSetting.setWidth(size);

    Widget fallback() => Container(
      width: scaledSize,
      height: scaledSize,
      color: palette.codeBackground,
      alignment: Alignment.center,
      child: initial.isNotEmpty
          ? Text(
              initial,
              style: AppTypography.label.copyWith(
                fontSize: AppSetting.setFontSize(size * 0.42),
                color: palette.textSecondary,
              ),
            )
          : Icon(
              TablerIcons.user,
              size: scaledSize * 0.45,
              color: palette.textSecondary,
            ),
    );

    final Widget inner = (url != null && url!.isNotEmpty)
        ? CachedNetworkImage(
            imageUrl: url!,
            width: scaledSize,
            height: scaledSize,
            fit: BoxFit.cover,
            fadeInDuration: reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 160),
            placeholder: (_, _) => fallback(),
            errorWidget: (_, _, _) => fallback(),
          )
        : fallback();

    return Container(
      width: scaledSize,
      height: scaledSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: palette.divider),
      ),
      child: ClipOval(child: inner),
    );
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
    final scaledBody = AppSetting.setFontSize(fontSize);
    final style = TextStyle(
      fontFamily: fontFamily,
      fontSize: scaledBody,
      height: lineHeight,
      color: palette.textPrimary,
    );
    final pGap = FreadReaderScale.paragraphGap(scaledBody);
    final h1Px = FreadReaderScale.h1(scaledBody);
    final h2Px = FreadReaderScale.h2(scaledBody);
    final h3Px = FreadReaderScale.h3(scaledBody);
    final h4Px = FreadReaderScale.h4(scaledBody);
    final codePx = FreadReaderScale.inlineCode(scaledBody).toStringAsFixed(1);
    final prePx = FreadReaderScale.codeBlock(scaledBody).toStringAsFixed(1);
    final capPx = FreadReaderScale.caption(scaledBody).toStringAsFixed(1);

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
                top: AppSetting.setHeight(tag == 'h3' ? 24 : 30),
                bottom: AppSetting.setHeight(tag == 'h3' ? 8 : 10),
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

        if (tag == 'button' && element.classes.contains('code-copy-btn')) {
          return const SizedBox.shrink();
        }
        if (tag == 'div') {
          if (element.classes.contains('dark:hidden') && !palette.isLight) {
            return const SizedBox.shrink();
          }
          if (element.classes.contains('hidden') &&
              element.classes.contains('dark:block') &&
              palette.isLight) {
            return const SizedBox.shrink();
          }
        }
        if (tag == 'pre') {
          final isLightShiki = element.classes.contains('github-light');
          final isDarkShiki = element.classes.contains('github-dark');
          final useTokenColors =
              (!isLightShiki || palette.isLight) &&
              (!isDarkShiki || !palette.isLight);
          final baseCodeStyle = TextStyle(
            fontFamily: AppTypography.monoFamily,
            fontSize: FreadReaderScale.codeBlock(scaledBody),
            height: 1.55,
            color: palette.textPrimary,
          );
          final extracted = _extractCodeSnippet(
            element,
            baseCodeStyle,
            useTokenColors: useTokenColors,
          );
          if (extracted.plainCode.trim().isEmpty) {
            return const SizedBox.shrink();
          }
          return _FreadCodeBlock(
            plainCode: extracted.plainCode,
            richSpan: extracted.richSpan,
            language: extracted.language,
            palette: palette,
          );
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
          padding: EdgeInsets.only(
            top: AppSetting.setHeight(20),
            bottom: AppSetting.setHeight(8),
          ),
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
            final inBlockquote = element.parent?.localName == 'blockquote';
            final isLastInBlockquote =
                inBlockquote && element.parent?.children.lastOrNull == element;
            return {
              'margin-top': '0',
              'margin-bottom': isLastInBlockquote
                  ? '0'
                  : inBlockquote
                  ? '${(pGap * 0.6).round()}px'
                  : '${pGap}px',
              'text-align': textAlign == TextAlign.justify ? 'justify' : 'left',
            };
          case 'ul':
          case 'ol':
            return {
              'margin-top': '0',
              'margin-bottom': '${pGap}px',
              'margin-left': '0',
              'margin-right': '0',
              'padding-left': '20px',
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
              'text-decoration': 'none',
              'text-decoration-line': 'none',
            };
          case 'blockquote':
            return {
              'border-left': '3px solid ${_rgba(palette.link, 0.45)}',
              'margin-top': '20px',
              'margin-bottom': '20px',
              'margin-left': '0',
              'margin-right': '0',
              'padding': '2px 0 2px 14px',
              'font-style': 'italic',
              'color': _hex(palette.textSecondary),
            };
          case 'code':
            return {
              'font-family': 'SpaceMono',
              'background-color': _hex(palette.codeBackground),
              'color': _hex(palette.textPrimary),
              'border': '1px solid ${_hex(palette.divider)}',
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
              'margin-left': '0',
              'margin-right': '0',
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

typedef _CodeSegment = ({String text, TextStyle style});

class _FreadCodeBlock extends StatefulWidget {
  const _FreadCodeBlock({
    required this.plainCode,
    required this.richSpan,
    required this.language,
    required this.palette,
  });

  final String plainCode;
  final TextSpan richSpan;
  final String language;
  final ReaderPalette palette;

  @override
  State<_FreadCodeBlock> createState() => _FreadCodeBlockState();
}

class _FreadCodeBlockState extends State<_FreadCodeBlock> {
  bool _copied = false;
  Timer? _resetTimer;

  @override
  void dispose() {
    _resetTimer?.cancel();
    super.dispose();
  }

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.plainCode));
    unawaited(HapticFeedback.lightImpact());
    if (!mounted) return;
    _resetTimer?.cancel();
    setState(() => _copied = true);
    _resetTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final palette = widget.palette;
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final copyLabel = l10n?.copyCode ?? 'Copy';
    final copiedLabel = l10n?.copiedShort ?? 'Copied';
    final label = widget.language.isNotEmpty
        ? widget.language.toUpperCase()
        : 'CODE';
    final headerBg = Color.lerp(
      palette.codeBackground,
      palette.background,
      palette.isLight ? 0.35 : 0.45,
    );

    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.mdH),
      child: Container(
        decoration: BoxDecoration(
          color: palette.codeBackground,
          borderRadius: AppRadius.mediumRadius,
          border: Border.all(color: palette.divider),
        ),
        child: ClipRRect(
          borderRadius: AppRadius.mediumRadius,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.smW,
                  vertical: AppSetting.setHeight(7),
                ),
                decoration: BoxDecoration(
                  color: headerBg,
                  border: Border(
                    bottom: BorderSide(color: palette.divider),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      TablerIcons.code,
                      size: AppSetting.setWidth(14),
                      color: palette.textSecondary,
                    ),
                    Space.w(6),
                    Text(
                      label,
                      style: AppTypography.monoSmall.copyWith(
                        fontSize: AppSetting.setFontSize(11),
                        letterSpacing: 0.7,
                        fontWeight: FontWeight.w600,
                        color: palette.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    Semantics(
                      button: true,
                      label: _copied ? copiedLabel : copyLabel,
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: _copy,
                          borderRadius: AppRadius.xsRadius,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSpacing.xsW,
                              vertical: AppSpacing.xxsH,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _copied
                                      ? TablerIcons.check
                                      : TablerIcons.copy,
                                  size: AppSetting.setWidth(14),
                                  color: _copied
                                      ? AppColors.success
                                      : palette.textSecondary,
                                ),
                                Space.w(5),
                                Text(
                                  _copied ? copiedLabel : copyLabel,
                                  style: AppTypography.monoSmall.copyWith(
                                    fontSize: AppSetting.setFontSize(11),
                                    fontWeight: _copied
                                        ? FontWeight.w600
                                        : FontWeight.w500,
                                    color: _copied
                                        ? AppColors.success
                                        : palette.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.all(AppSetting.setWidth(14)),
                child: SelectionArea(
                  child: Text.rich(
                    widget.richSpan,
                    softWrap: false,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

({String plainCode, TextSpan richSpan, String language}) _extractCodeSnippet(
  dom.Element pre,
  TextStyle baseStyle, {
  required bool useTokenColors,
}) {
  final segments = <_CodeSegment>[];

  void walk(dom.Node node, TextStyle inherited) {
    if (node is dom.Text) {
      if (node.text.isNotEmpty) {
        segments.add((text: node.text, style: inherited));
      }
      return;
    }
    if (node is! dom.Element) return;
    if (node.localName == 'br') {
      segments.add((text: '\n', style: inherited));
      return;
    }
    final nextStyle = useTokenColors
        ? _mergeInlineCodeStyle(inherited, node.attributes['style'])
        : inherited;
    for (final child in node.nodes) {
      walk(child, nextStyle);
    }
  }

  final preStyle = useTokenColors
      ? _mergeInlineCodeStyle(baseStyle, pre.attributes['style'])
      : baseStyle;
  for (final child in pre.nodes) {
    walk(child, preStyle);
  }

  final normalized = <_CodeSegment>[];
  for (final seg in segments) {
    final clean = seg.text.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
    if (clean.isNotEmpty) {
      normalized.add((text: clean, style: seg.style));
    }
  }
  if (normalized.isNotEmpty && normalized.first.text.startsWith('\n')) {
    final first = normalized.removeAt(0);
    final rest = first.text.substring(1);
    if (rest.isNotEmpty) {
      normalized.insert(0, (text: rest, style: first.style));
    }
  }
  if (normalized.isNotEmpty && normalized.last.text.endsWith('\n')) {
    final last = normalized.removeLast();
    final trimmed = last.text.substring(0, last.text.length - 1);
    if (trimmed.isNotEmpty) {
      normalized.add((text: trimmed, style: last.style));
    }
  }

  final plain = normalized.map((s) => s.text).join();
  final richSpan = TextSpan(
    style: baseStyle,
    children: [
      for (final seg in normalized) TextSpan(text: seg.text, style: seg.style),
    ],
  );
  return (
    plainCode: plain,
    richSpan: richSpan,
    language: _detectCodeLanguage(pre),
  );
}

String _detectCodeLanguage(dom.Element pre) {
  final attr =
      pre.attributes['data-language'] ?? pre.attributes['data-lang'] ?? '';
  if (attr.trim().isNotEmpty) return attr.trim();
  final candidates = <String>[
    ...pre.classes,
    for (final child in pre.children)
      if (child.localName == 'code') ...child.classes,
  ];
  for (final cls in candidates) {
    final lower = cls.toLowerCase();
    if (lower.startsWith('language-') && lower.length > 9) {
      return lower.substring(9);
    }
    if (lower.startsWith('lang-') && lower.length > 5) {
      return lower.substring(5);
    }
  }
  return '';
}

TextStyle _mergeInlineCodeStyle(TextStyle base, String? inlineStyle) {
  if (inlineStyle == null || inlineStyle.trim().isEmpty) return base;
  var result = base;
  for (final decl in inlineStyle.split(';')) {
    final colon = decl.indexOf(':');
    if (colon <= 0) continue;
    final prop = decl.substring(0, colon).trim().toLowerCase();
    final val = decl.substring(colon + 1).trim();
    if (val.isEmpty) continue;
    if (prop == 'color') {
      final parsed = _parseCssColor(val);
      if (parsed != null) result = result.copyWith(color: parsed);
    } else if (prop == 'font-style' && val.toLowerCase() == 'italic') {
      result = result.copyWith(fontStyle: FontStyle.italic);
    } else if (prop == 'font-weight') {
      final lower = val.toLowerCase();
      if (lower == 'bold' || lower == '700' || lower == '600') {
        result = result.copyWith(fontWeight: FontWeight.w700);
      }
    }
  }
  return result;
}

Color? _parseCssColor(String raw) {
  final v = raw.trim().toLowerCase();
  if (v.startsWith('#')) {
    final hex = v.substring(1);
    if (hex.length == 3) {
      final expanded = hex.split('').map((c) => '$c$c').join();
      final value = int.tryParse('ff$expanded', radix: 16);
      return value == null ? null : Color(value);
    }
    if (hex.length == 6) {
      final value = int.tryParse('ff$hex', radix: 16);
      return value == null ? null : Color(value);
    }
    if (hex.length == 8) {
      final rgb = hex.substring(0, 6);
      final alpha = hex.substring(6, 8);
      final value = int.tryParse('$alpha$rgb', radix: 16);
      return value == null ? null : Color(value);
    }
    return null;
  }
  final rgbMatch = RegExp(
    r'^rgba?\(\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)(?:\s*,\s*([0-9.]+))?\s*\)$',
  ).firstMatch(v);
  if (rgbMatch != null) {
    final r = int.tryParse(rgbMatch.group(1)!)?.clamp(0, 255);
    final g = int.tryParse(rgbMatch.group(2)!)?.clamp(0, 255);
    final b = int.tryParse(rgbMatch.group(3)!)?.clamp(0, 255);
    if (r == null || g == null || b == null) return null;
    final a = double.tryParse(rgbMatch.group(4) ?? '1') ?? 1.0;
    return Color.fromRGBO(r, g, b, a.clamp(0.0, 1.0));
  }
  return null;
}
