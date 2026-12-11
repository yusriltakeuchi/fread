import 'package:flutter/material.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

class FreadButton extends StatelessWidget {
  const FreadButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = FreadButtonVariant.primary,
    this.expand = false,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final FreadButtonVariant variant;
  final bool expand;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final effectiveOnPressed = isLoading ? null : onPressed;
    final loaderSize = AppSetting.setWidth(16);
    final child = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading) ...[
          SizedBox(
            width: loaderSize,
            height: loaderSize,
            child: const CircularProgressIndicator(strokeWidth: 2),
          ),
          Space.w(AppSpacing.xs),
        ] else if (icon != null) ...[
          Icon(icon, size: AppSetting.setWidth(18)),
          Space.w(AppSpacing.xs),
        ],
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
      ],
    );

    final button = switch (variant) {
      FreadButtonVariant.primary => FilledButton(
        onPressed: effectiveOnPressed,
        child: child,
      ),
      FreadButtonVariant.secondary => OutlinedButton(
        onPressed: effectiveOnPressed,
        child: child,
      ),
      FreadButtonVariant.text => TextButton(
        onPressed: effectiveOnPressed,
        child: child,
      ),
      FreadButtonVariant.danger => FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.errorContainer,
          foregroundColor: AppColors.textPrimary,
        ),
        onPressed: effectiveOnPressed,
        child: child,
      ),
    };

    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}

enum FreadButtonVariant { primary, secondary, text, danger }

class FreadTextField extends StatelessWidget {
  const FreadTextField({
    super.key,
    required this.controller,
    this.hintText,
    this.label,
    this.errorText,
    this.prefixIcon,
    this.suffix,
    this.onSubmitted,
    this.onChanged,
    this.maxLines = 1,
    this.autofocus = false,
    this.textInputAction = TextInputAction.done,
    this.keyboardType,
  });

  final TextEditingController controller;
  final String? hintText;
  final String? label;
  final String? errorText;
  final IconData? prefixIcon;
  final Widget? suffix;
  final ValueChanged<String>? onSubmitted;
  final ValueChanged<String>? onChanged;
  final int maxLines;
  final bool autofocus;
  final TextInputAction textInputAction;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(label!.toUpperCase(), style: AppTypography.monoSmall),
          Space.h(6),
        ],
        TextField(
          controller: controller,
          autofocus: autofocus,
          maxLines: maxLines,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          onSubmitted: onSubmitted,
          onChanged: onChanged,
          style: AppTypography.body.copyWith(
            fontSize: AppSetting.setFontSize(15),
          ),
          decoration: InputDecoration(
            hintText: hintText,
            errorText: errorText,
            prefixIcon: prefixIcon == null
                ? null
                : Icon(
                    prefixIcon,
                    size: AppSetting.setWidth(18),
                    color: AppColors.textTertiary,
                  ),
            suffixIcon: suffix,
          ),
        ),
      ],
    );
  }
}

class FreadSearchField extends StatelessWidget {
  const FreadSearchField({
    super.key,
    required this.controller,
    required this.hintText,
    this.onChanged,
    this.onSubmitted,
    this.autofocus = false,
    this.onClear,
  });

  final TextEditingController controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool autofocus;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      autofocus: autofocus,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      textInputAction: TextInputAction.search,
      style: AppTypography.body.copyWith(fontSize: AppSetting.setFontSize(15)),
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: Icon(
          TablerIcons.search,
          size: AppSetting.setWidth(18),
          color: AppColors.textTertiary,
        ),
        suffixIcon: ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          builder: (context, value, _) {
            if (value.text.isEmpty) return const SizedBox.shrink();
            return IconButton(
              tooltip: context.l10n.clear,
              onPressed: () {
                controller.clear();
                onClear?.call();
                onChanged?.call('');
              },
              icon: Icon(TablerIcons.x, size: AppSetting.setWidth(16)),
            );
          },
        ),
      ),
    );
  }
}

class FreadSegmentedControl<T> extends StatelessWidget {
  const FreadSegmentedControl({
    super.key,
    required this.values,
    required this.labels,
    required this.selected,
    required this.onChanged,
  });

  final List<T> values;
  final List<String> labels;
  final T selected;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    assert(values.length == labels.length);
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final minSegmentHeight = AppSetting.setHeight(40).clamp(38.0, 48.0);
    return Container(
      padding: EdgeInsets.all(AppSetting.setWidth(3)),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: AppRadius.mediumRadius,
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          for (var i = 0; i < values.length; i++)
            Expanded(
              child: Semantics(
                button: true,
                selected: values[i] == selected,
                child: InkWell(
                  borderRadius: AppRadius.smallRadius,
                  onTap: () => onChanged(values[i]),
                  child: AnimatedContainer(
                    duration: reduceMotion ? Duration.zero : AppDurations.fast,
                    constraints: BoxConstraints(minHeight: minSegmentHeight),
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSetting.setWidth(4),
                      vertical: AppSetting.setHeight(10),
                    ),
                    decoration: BoxDecoration(
                      color: values[i] == selected
                          ? AppColors.primarySurface
                          : Colors.transparent,
                      borderRadius: AppRadius.smallRadius,
                    ),
                    child: Text(
                      labels[i],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: AppTypography.label.copyWith(
                        fontSize: AppSetting.setFontSize(12.5),
                        color: values[i] == selected
                            ? AppColors.primary
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
