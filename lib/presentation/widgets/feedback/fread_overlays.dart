import 'package:flutter/material.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

ScaffoldFeatureController<SnackBar, SnackBarClosedReason>? showFreadSnackBar(
  BuildContext context,
  String message, {
  String? actionLabel,
  VoidCallback? onAction,
  Duration duration = const Duration(seconds: 4),
  bool persist = false,
}) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return null;
  messenger.hideCurrentSnackBar();
  return messenger.showSnackBar(
    SnackBar(
      key: UniqueKey(),
      duration: duration,
      persist: persist,
      content: Text(message),
      action: actionLabel == null || onAction == null
          ? null
          : SnackBarAction(
              label: actionLabel,
              textColor: AppColors.primary,
              onPressed: onAction,
            ),
    ),
  );
}

Future<bool> showFreadConfirm(
  BuildContext context, {
  required String title,
  required String message,
  String? confirmLabel,
  bool destructive = false,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(
            confirmLabel ?? context.l10n.confirm,
            style: TextStyle(
              color: destructive ? AppColors.error : AppColors.primary,
            ),
          ),
        ),
      ],
    ),
  );
  return result ?? false;
}

Future<T?> showFreadCustomSheet<T>(
  BuildContext context, {
  required String title,
  required WidgetBuilder builder,
  Widget? trailing,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    builder: (sheetContext) {
      final viewInsets = MediaQuery.viewInsetsOf(sheetContext);
      return SafeArea(
        child: Padding(
          padding: EdgeInsets.only(bottom: viewInsets.bottom),
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.lgW,
              AppSpacing.smH,
              AppSpacing.lgW,
              AppSpacing.xlH,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: AppSetting.setWidth(32),
                    height: AppSetting.setHeight(4),
                    decoration: BoxDecoration(
                      color: AppColors.borderStrong,
                      borderRadius: AppRadius.pillRadius,
                    ),
                  ),
                ),
                Space.h(AppSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.title,
                      ),
                    ),
                    ?trailing,
                  ],
                ),
                Space.h(AppSpacing.md),
                builder(sheetContext),
              ],
            ),
          ),
        ),
      );
    },
  );
}

Future<T?> showFreadSheet<T>(
  BuildContext context, {
  required String title,
  required List<Widget> children,
}) {
  return showFreadCustomSheet<T>(
    context,
    title: title,
    builder: (_) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    ),
  );
}

class FreadSheetAction extends StatelessWidget {
  const FreadSheetAction({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.destructive = false,
    this.trailing,
    this.enabled = true,
    this.disabledTooltip,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool destructive;
  final Widget? trailing;
  final bool enabled;
  final String? disabledTooltip;

  @override
  Widget build(BuildContext context) {
    final active = enabled && onTap != null;
    final color = !active
        ? AppColors.textTertiary
        : destructive
        ? AppColors.error
        : AppColors.textPrimary;

    final row = InkWell(
      onTap: active ? onTap : null,
      borderRadius: AppRadius.smallRadius,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: AppSetting.setHeight(44).clamp(44.0, 52.0),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: AppSetting.setHeight(10)),
          child: Row(
            children: [
              Icon(icon, size: AppSetting.setWidth(20), color: color),
              Space.w(AppSpacing.md),
              Expanded(
                child: Text(
                  label,
                  style: AppTypography.body.copyWith(color: color),
                ),
              ),
              ?trailing,
            ],
          ),
        ),
      ),
    );

    if (!active && disabledTooltip != null && disabledTooltip!.isNotEmpty) {
      return Tooltip(message: disabledTooltip!, child: row);
    }
    return row;
  }
}

class FreadSettingRow extends StatelessWidget {
  const FreadSettingRow({
    super.key,
    required this.label,
    this.subtitle,
    this.value,
    this.icon,
    this.onTap,
    this.trailing,
    this.destructive = false,
  });

  final String label;
  final String? subtitle;
  final String? value;
  final IconData? icon;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: AppSetting.setHeight(48).clamp(44.0, 56.0),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.smH),
          child: Row(
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: AppSetting.setWidth(18),
                  color: destructive
                      ? AppColors.error
                      : AppColors.textSecondary,
                ),
                Space.w(AppSpacing.md),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label,
                      style: AppTypography.body.copyWith(
                        color: destructive
                            ? AppColors.error
                            : AppColors.textPrimary,
                      ),
                    ),
                    if (subtitle != null && subtitle!.isNotEmpty) ...[
                      Space.h(2),
                      Text(
                        subtitle!,
                        style: AppTypography.caption.copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (value != null) ...[
                Space.w(AppSpacing.xs),
                Text(
                  value!,
                  style: AppTypography.monoSmall.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
              if (trailing != null) ...[
                Space.w(AppSpacing.xs),
                trailing!,
              ] else if (onTap != null) ...[
                Space.w(AppSpacing.xs),
                Icon(
                  TablerIcons.chevronRight,
                  size: AppSetting.setWidth(18),
                  color: AppColors.textTertiary,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// A section card used to group settings rows without heavy elevation.
class FreadGroup extends StatelessWidget {
  const FreadGroup({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.only(
            left: AppSpacing.xsW,
            bottom: AppSpacing.xsH,
          ),
          child: Text(
            title.toUpperCase(),
            style: AppTypography.monoSmall.copyWith(
              color: AppColors.textTertiary,
              letterSpacing: 1.2,
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.mdW),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppRadius.largeRadius,
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              for (var i = 0; i < children.length; i++) ...[
                children[i],
                if (i != children.length - 1)
                  const Divider(height: 1, color: AppColors.divider),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// Clean pill-shaped selectable chip (34px visual height, crisp padding,
/// `primaryContainer` selected fill).
class FreadChipButton extends StatelessWidget {
  const FreadChipButton({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.count,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int? count;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: count != null ? '$label $count' : label,
      child: Material(
        color: selected
            ? AppColors.primaryContainer
            : AppColors.surfaceContainer,
        borderRadius: AppRadius.pillRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.pillRadius,
          child: Container(
            height: AppSetting.setHeight(34).clamp(32.0, 40.0),
            padding: EdgeInsets.symmetric(horizontal: AppSetting.setWidth(14)),
            decoration: BoxDecoration(
              borderRadius: AppRadius.pillRadius,
              border: Border.all(
                color: selected ? AppColors.primaryContainer : AppColors.border,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: AppTypography.label.copyWith(
                    fontSize: AppSetting.setFontSize(12.5),
                    color: selected
                        ? AppColors.textOnPrimary
                        : AppColors.textSecondary,
                  ),
                ),
                if (count != null && count! > 0) ...[
                  Space.w(6),
                  Text(
                    '$count',
                    style: AppTypography.monoSmall.copyWith(
                      color: selected
                          ? AppColors.textOnPrimary.withValues(alpha: 0.78)
                          : AppColors.textTertiary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
