import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';

/// The `fread` wordmark with the lime full stop.
class FreadWordmark extends StatelessWidget {
  const FreadWordmark({
    super.key,
    this.size = 24,
    this.showDot = true,
    this.color = AppColors.textPrimary,
  });

  final double size;
  final bool showDot;
  final Color color;

  @override
  Widget build(BuildContext context) {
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
                fontSize: size,
                height: 1,
                letterSpacing: -0.5,
                color: color,
              ),
            ),
            if (showDot)
              TextSpan(
                text: '.',
                style: TextStyle(
                  fontFamily: AppTypography.displayFamily,
                  fontWeight: FontWeight.w700,
                  fontSize: size,
                  height: 1,
                  color: AppColors.primaryContainer,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// The paper-page mark used on onboarding and about screens.
class FreadMark extends StatelessWidget {
  const FreadMark({super.key, this.size = 64});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/brand/mark.svg',
      width: size,
      height: size,
      semanticsLabel: context.l10n.appName,
    );
  }
}

class FreadTagline extends StatelessWidget {
  const FreadTagline({super.key, this.text});

  final String? text;

  @override
  Widget build(BuildContext context) {
    final effective = text ?? context.l10n.tagline;
    return Text(
      effective.toUpperCase(),
      style: AppTypography.monoSmall.copyWith(
        color: AppColors.primary,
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
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: AppSpacing.xs),
        Text(label, style: AppTypography.monoSmall),
      ],
    );
  }
}
