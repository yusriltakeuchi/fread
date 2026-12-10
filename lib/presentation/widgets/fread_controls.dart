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
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final FreadButtonVariant variant;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final child = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 18),
          const SizedBox(width: AppSpacing.xs),
        ],
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
      ],
    );

    final button = switch (variant) {
      FreadButtonVariant.primary => FilledButton(
        onPressed: onPressed,
        child: child,
      ),
      FreadButtonVariant.secondary => OutlinedButton(
        onPressed: onPressed,
        child: child,
      ),
      FreadButtonVariant.text => TextButton(onPressed: onPressed, child: child),
      FreadButtonVariant.danger => FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.errorContainer,
          foregroundColor: AppColors.textPrimary,
        ),
        onPressed: onPressed,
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
          const SizedBox(height: 6),
        ],
        TextField(
          controller: controller,
          autofocus: autofocus,
          maxLines: maxLines,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          onSubmitted: onSubmitted,
          style: AppTypography.body.copyWith(fontSize: 15),
          decoration: InputDecoration(
            hintText: hintText,
            errorText: errorText,
            prefixIcon: prefixIcon == null
                ? null
                : Icon(prefixIcon, size: 18, color: AppColors.textTertiary),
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
      style: AppTypography.body.copyWith(fontSize: 15),
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: const Icon(
          TablerIcons.search,
          size: 18,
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
              icon: const Icon(TablerIcons.x, size: 16),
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
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppRadius.md),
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
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  onTap: () => onChanged(values[i]),
                  child: AnimatedContainer(
                    duration: AppDurations.fast,
                    padding: const EdgeInsets.symmetric(vertical: 9),
                    decoration: BoxDecoration(
                      color: values[i] == selected
                          ? AppColors.primarySurface
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Text(
                      labels[i],
                      textAlign: TextAlign.center,
                      style: AppTypography.label.copyWith(
                        fontSize: 12.5,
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
