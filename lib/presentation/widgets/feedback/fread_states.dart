import 'package:flutter/material.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/presentation/widgets/common/fread_controls.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

class FreadSkeleton extends StatelessWidget {
  const FreadSkeleton({
    super.key,
    this.width,
    this.height = 14,
    this.radius = AppRadius.xs,
  });

  final double? width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final box = Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
    if (MediaQuery.disableAnimationsOf(context)) return box;
    return Shimmer.fromColors(
      baseColor: AppColors.surfaceContainer,
      highlightColor: AppColors.surfaceBright,
      period: const Duration(milliseconds: 1400),
      child: box,
    );
  }
}

class FreadCardSkeleton extends StatelessWidget {
  const FreadCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: AppColors.border),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FreadSkeleton(width: 80, height: 10),
                SizedBox(height: 10),
                FreadSkeleton(height: 16),
                SizedBox(height: 6),
                FreadSkeleton(width: 220, height: 16),
                SizedBox(height: 12),
                FreadSkeleton(height: 11),
                SizedBox(height: 8),
                FreadSkeleton(width: 140, height: 11),
              ],
            ),
          ),
          SizedBox(width: AppSpacing.md),
          FreadSkeleton(width: 88, height: 66, radius: AppRadius.sm),
        ],
      ),
    );
  }
}

class FreadLoadingState extends StatelessWidget {
  const FreadLoadingState({super.key, this.count = 5});

  final int count;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: count,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (_, _) => const FreadCardSkeleton(),
    );
  }
}

class FreadEmptyState extends StatelessWidget {
  const FreadEmptyState({
    super.key,
    required this.title,
    this.body,
    this.icon = TablerIcons.inbox,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? body;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: AppColors.border),
              ),
              child: Icon(icon, size: 28, color: AppColors.textTertiary),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTypography.title,
            ),
            if (body != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                body!,
                textAlign: TextAlign.center,
                style: AppTypography.bodySecondary,
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: AppSpacing.lg),
              FreadButton(
                label: actionLabel!,
                onPressed: onAction,
                variant: FreadButtonVariant.secondary,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class FreadErrorState extends StatelessWidget {
  const FreadErrorState({
    super.key,
    required this.message,
    this.onRetry,
    this.retryLabel,
    this.retryDisabled = false,
    this.secondaryLabel,
    this.onSecondary,
    this.tertiaryLabel,
    this.onTertiary,
  });

  final String message;
  final VoidCallback? onRetry;
  final String? retryLabel;
  final bool retryDisabled;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;
  final String? tertiaryLabel;
  final VoidCallback? onTertiary;

  @override
  Widget build(BuildContext context) {
    final effectiveRetry = retryLabel ?? context.l10n.retry;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              TablerIcons.alertTriangle,
              size: 28,
              color: AppColors.warning,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTypography.bodySecondary,
            ),
            if (onRetry != null || retryDisabled) ...[
              const SizedBox(height: AppSpacing.lg),
              FreadButton(
                label: effectiveRetry,
                onPressed: retryDisabled ? null : onRetry,
                icon: TablerIcons.refresh,
              ),
            ],
            if (secondaryLabel != null && onSecondary != null) ...[
              const SizedBox(height: AppSpacing.xs),
              TextButton(onPressed: onSecondary, child: Text(secondaryLabel!)),
            ],
            if (tertiaryLabel != null && onTertiary != null) ...[
              const SizedBox(height: AppSpacing.xxs),
              TextButton(onPressed: onTertiary, child: Text(tertiaryLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}

class FreadBanner extends StatelessWidget {
  const FreadBanner({
    super.key,
    required this.message,
    this.icon = TablerIcons.infoCircle,
    this.actionLabel,
    this.onAction,
  });

  final String message;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.borderStrong),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.textSecondary),
          const SizedBox(width: AppSpacing.xs),
          Expanded(child: Text(message, style: AppTypography.bodySecondary)),
          if (actionLabel != null && onAction != null)
            TextButton(
              onPressed: onAction,
              style: TextButton.styleFrom(
                minimumSize: const Size(44, 44),
                padding: const EdgeInsets.symmetric(horizontal: 10),
              ),
              child: Text(actionLabel!),
            ),
        ],
      ),
    );
  }
}
