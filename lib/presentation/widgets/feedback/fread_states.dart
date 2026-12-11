import 'package:flutter/material.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/gen/assets.gen.dart';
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
    final scaledWidth = width == null
        ? null
        : (width!.isFinite ? AppSetting.setWidth(width!) : width);
    final box = Container(
      width: scaledWidth,
      height: AppSetting.setHeight(height),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSetting.setRadius(radius)),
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
      padding: EdgeInsets.all(AppSpacing.mdW),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.xlRadius,
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const FreadSkeleton(width: 80, height: 10),
                Space.h(10),
                const FreadSkeleton(height: 16),
                Space.h(6),
                const FreadSkeleton(width: 220, height: 16),
                Space.h(12),
                const FreadSkeleton(height: 11),
                Space.h(8),
                const FreadSkeleton(width: 140, height: 11),
              ],
            ),
          ),
          Space.w(AppSpacing.md),
          const FreadSkeleton(width: 88, height: 66, radius: AppRadius.sm),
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
      padding: EdgeInsets.all(AppSpacing.screenHorizontalW),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: count,
      separatorBuilder: (_, _) => Space.h(AppSpacing.sm),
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
    this.illustration,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? body;
  final IconData icon;
  final AssetGenImage? illustration;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final illustrationHeight = AppSetting.setHeight(156).clamp(120.0, 184.0);
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.xxlW,
          vertical: AppSpacing.xlH,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (illustration != null)
              SizedBox(
                height: illustrationHeight,
                child: illustration!.image(
                  fit: BoxFit.contain,
                  excludeFromSemantics: true,
                ),
              )
            else
              Container(
                padding: EdgeInsets.all(AppSpacing.mdW),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  borderRadius: AppRadius.largeRadius,
                  border: Border.all(color: AppColors.border),
                ),
                child: Icon(
                  icon,
                  size: AppSetting.setWidth(28),
                  color: AppColors.textTertiary,
                ),
              ),
            Space.h(AppSpacing.md),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTypography.title,
            ),
            if (body != null) ...[
              Space.h(AppSpacing.xs),
              Text(
                body!,
                textAlign: TextAlign.center,
                style: AppTypography.bodySecondary,
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              Space.h(AppSpacing.lg),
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
    this.illustration,
    this.onRetry,
    this.retryLabel,
    this.retryDisabled = false,
    this.secondaryLabel,
    this.onSecondary,
    this.tertiaryLabel,
    this.onTertiary,
  });

  final String message;
  final AssetGenImage? illustration;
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
    final effectiveIllustration =
        illustration ?? Assets.illustrations.errorState;
    final illustrationHeight = AppSetting.setHeight(156).clamp(120.0, 184.0);
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.xxlW,
          vertical: AppSpacing.xlH,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: illustrationHeight,
              child: effectiveIllustration.image(
                fit: BoxFit.contain,
                excludeFromSemantics: true,
              ),
            ),
            Space.h(AppSpacing.md),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTypography.bodySecondary,
            ),
            if (onRetry != null || retryDisabled) ...[
              Space.h(AppSpacing.lg),
              FreadButton(
                label: effectiveRetry,
                onPressed: retryDisabled ? null : onRetry,
              ),
            ],
            if (secondaryLabel != null && onSecondary != null) ...[
              Space.h(AppSpacing.xs),
              TextButton(onPressed: onSecondary, child: Text(secondaryLabel!)),
            ],
            if (tertiaryLabel != null && onTertiary != null) ...[
              Space.h(AppSpacing.xxs),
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
    final compactHeight = AppSetting.setHeight(44).clamp(44.0, 52.0);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.mdW,
        vertical: AppSpacing.xsH,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: AppRadius.mediumRadius,
        border: Border.all(color: AppColors.borderStrong),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: AppSetting.setWidth(16),
            color: AppColors.textSecondary,
          ),
          Space.w(AppSpacing.xs),
          Expanded(child: Text(message, style: AppTypography.bodySecondary)),
          if (actionLabel != null && onAction != null)
            TextButton(
              onPressed: onAction,
              style: TextButton.styleFrom(
                minimumSize: Size(AppSetting.setWidth(44), compactHeight),
                padding: EdgeInsets.symmetric(
                  horizontal: AppSetting.setWidth(10),
                ),
              ),
              child: Text(actionLabel!),
            ),
        ],
      ),
    );
  }
}
