import 'package:flutter/material.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';

enum FreadBadgeTone { primary, neutral, success, warning, danger }

class FreadBadge extends StatelessWidget {
  const FreadBadge({
    super.key,
    required this.label,
    this.tone = FreadBadgeTone.neutral,
    this.icon,
  });

  final String label;
  final FreadBadgeTone tone;
  final IconData? icon;

  Color get _background => switch (tone) {
    FreadBadgeTone.primary => AppColors.primarySurface,
    FreadBadgeTone.neutral => AppColors.surfaceContainer,
    FreadBadgeTone.success => AppColors.success.withValues(alpha: 0.14),
    FreadBadgeTone.warning => AppColors.warning.withValues(alpha: 0.14),
    FreadBadgeTone.danger => AppColors.error.withValues(alpha: 0.16),
  };

  Color get _foreground => switch (tone) {
    FreadBadgeTone.primary => AppColors.primary,
    FreadBadgeTone.neutral => AppColors.textSecondary,
    FreadBadgeTone.success => AppColors.success,
    FreadBadgeTone.warning => AppColors.warning,
    FreadBadgeTone.danger => AppColors.error,
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: _background,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(
          color: tone == FreadBadgeTone.primary
              ? AppColors.primary.withValues(alpha: 0.35)
              : AppColors.border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: _foreground),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: AppTypography.monoSmall.copyWith(color: _foreground),
          ),
        ],
      ),
    );
  }
}

class FreadSectionHeader extends StatelessWidget {
  const FreadSectionHeader({
    super.key,
    required this.title,
    this.trailing,
    this.padding = const EdgeInsets.only(bottom: AppSpacing.sm),
  });

  final String title;
  final Widget? trailing;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        children: [
          Expanded(
            child: Text(
              title.toUpperCase(),
              style: AppTypography.monoSmall.copyWith(
                letterSpacing: 1.2,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
