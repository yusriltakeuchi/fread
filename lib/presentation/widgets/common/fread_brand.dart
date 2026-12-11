import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';

/// Surface context used to select the matching brand mark and wordmark palette.
enum FreadBrandVariant {
  /// Automatically resolves from the surrounding [Material] background color,
  /// falling back to [Theme.of(context).brightness].
  auto,

  /// Original dark-ink mark (`mark.svg`) and ink typography for light/white surfaces.
  onLight,

  /// Light paper/white mark (`mark-light.svg`) and light typography for dark surfaces.
  onDark,
}

Brightness _resolveBrandSurfaceBrightness(
  BuildContext context,
  FreadBrandVariant variant,
) {
  return switch (variant) {
    FreadBrandVariant.onLight => Brightness.light,
    FreadBrandVariant.onDark => Brightness.dark,
    FreadBrandVariant.auto => _detectSurfaceBrightness(context),
  };
}

Brightness _detectSurfaceBrightness(BuildContext context) {
  final materialColor = Material.maybeOf(context)?.color;
  if (materialColor != null && materialColor.a >= 0.5) {
    return ThemeData.estimateBrightnessForColor(materialColor);
  }
  return Theme.of(context).brightness;
}

/// The `fread` wordmark with the lime full stop.
class FreadWordmark extends StatelessWidget {
  const FreadWordmark({
    super.key,
    this.size = 24,
    this.showDot = true,
    this.color,
    this.dotColor,
    this.variant = FreadBrandVariant.auto,
  });

  final double size;
  final bool showDot;
  final Color? color;
  final Color? dotColor;
  final FreadBrandVariant variant;

  @override
  Widget build(BuildContext context) {
    final isLightSurface =
        _resolveBrandSurfaceBrightness(context, variant) == Brightness.light;
    final resolvedColor =
        color ?? (isLightSurface ? AppColors.background : AppColors.textPrimary);
    final resolvedDotColor =
        dotColor ??
        (isLightSurface ? AppColors.paperText : AppColors.primaryContainer);

    final scaledSize = AppSetting.setFontSize(size);
    return Semantics(
      label: 'fread',
      excludeSemantics: true,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: 'fread',
              style: TextStyle(
                fontFamily: AppTypography.displayFamily,
                fontWeight: FontWeight.w700,
                fontSize: scaledSize,
                height: 1,
                letterSpacing: -0.5,
                color: resolvedColor,
              ),
            ),
            if (showDot)
              TextSpan(
                text: '.',
                style: TextStyle(
                  fontFamily: AppTypography.displayFamily,
                  fontWeight: FontWeight.w700,
                  fontSize: scaledSize,
                  height: 1,
                  color: resolvedDotColor,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// The open-page mark used on splash, onboarding, and about screens.
///
/// Automatically renders the original dark-ink mark (`mark.svg`) on light/white
/// surfaces and the light paper mark (`mark-light.svg`) on dark surfaces.
class FreadMark extends StatelessWidget {
  const FreadMark({
    super.key,
    this.size = 64,
    this.variant = FreadBrandVariant.auto,
  });

  static const String originalAsset = 'assets/brand/mark.svg';
  static const String lightAsset = 'assets/brand/mark-light.svg';

  static String assetFor(Brightness surfaceBrightness) =>
      surfaceBrightness == Brightness.light ? originalAsset : lightAsset;

  final double size;
  final FreadBrandVariant variant;

  @override
  Widget build(BuildContext context) {
    final surface = _resolveBrandSurfaceBrightness(context, variant);
    final scaledSize = AppSetting.setWidth(size);
    return SvgPicture.asset(
      assetFor(surface),
      width: scaledSize,
      height: scaledSize,
      semanticsLabel: context.l10n.appName,
    );
  }
}

/// The rounded-square app logo badge that adapts to light and dark surfaces.
class FreadLogo extends StatelessWidget {
  const FreadLogo({
    super.key,
    this.size = 64,
    this.variant = FreadBrandVariant.auto,
  });

  static const String originalAsset = 'assets/brand/logo.svg';
  static const String lightAsset = 'assets/brand/logo-light.svg';

  static String assetFor(Brightness surfaceBrightness) =>
      surfaceBrightness == Brightness.light ? originalAsset : lightAsset;

  final double size;
  final FreadBrandVariant variant;

  @override
  Widget build(BuildContext context) {
    final surface = _resolveBrandSurfaceBrightness(context, variant);
    final scaledSize = AppSetting.setWidth(size);
    return SvgPicture.asset(
      assetFor(surface),
      width: scaledSize,
      height: scaledSize,
      semanticsLabel: context.l10n.appName,
    );
  }
}

class FreadTagline extends StatelessWidget {
  const FreadTagline({
    super.key,
    this.text,
    this.color,
    this.variant = FreadBrandVariant.auto,
  });

  final String? text;
  final Color? color;
  final FreadBrandVariant variant;

  @override
  Widget build(BuildContext context) {
    final isLightSurface =
        _resolveBrandSurfaceBrightness(context, variant) == Brightness.light;
    final resolvedColor =
        color ?? (isLightSurface ? AppColors.paperText : AppColors.primary);
    final effective = text ?? context.l10n.tagline;
    return Text(
      effective.toUpperCase(),
      style: AppTypography.monoSmall.copyWith(
        color: resolvedColor,
        letterSpacing: 2.4,
      ),
    );
  }
}

/// Small status dot plus label, never colour-only.
class FreadStatusDot extends StatelessWidget {
  const FreadStatusDot({
    super.key,
    required this.label,
    this.color = AppColors.textTertiary,
  });

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final dotSize = AppSetting.setWidth(6);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: dotSize,
          height: dotSize,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        Space.w(AppSpacing.xs),
        Text(label, style: AppTypography.monoSmall),
      ],
    );
  }
}
