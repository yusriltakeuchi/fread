import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/settings/reader_settings_cubit.dart';
import 'package:fread/application/states/app/app_states.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/design_system/reader_palette.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/extensions/state_ext.dart';
import 'package:fread/domain/entities/settings/settings_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/presentation/widgets/common/fread_controls.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

/// Inline reader typography & theme quick-tuner opened directly over an article
/// via the `Aa` button. Also reuses the exact same 5-column theme swatch row &
/// 4-column font picker as `ReaderAppearanceScreen`.
Future<void> showQuickReaderAppearanceSheet(
  BuildContext context, {
  VoidCallback? onOpenFullSettings,
}) {
  final l10n = context.l10n;
  return showFreadCustomSheet<void>(
    context,
    title: l10n.appearance,
    trailing: onOpenFullSettings == null
        ? null
        : TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              onOpenFullSettings();
            },
            child: Text(l10n.moreOptions),
          ),
    builder: (sheetContext) => const _QuickAppearanceBody(),
  );
}

class _QuickAppearanceBody extends StatelessWidget {
  const _QuickAppearanceBody();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<ReaderSettingsCubit>();
    final platformBrightness = MediaQuery.platformBrightnessOf(context);

    return BlocBuilder<ReaderSettingsCubit, ReaderSettingsState>(
      builder: (context, state) {
        final prefs = state.current;
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ReaderThemeSwatchRow(
              selected: prefs.themeMode,
              platformBrightness: platformBrightness,
              onChanged: cubit.setTheme,
            ),
            Space.h(AppSpacing.md),
            ReaderFontPickerRow(
              selected: prefs.fontFamily,
              onChanged: cubit.setFont,
            ),
            Space.h(AppSpacing.md),
            Row(
              children: [
                Text(
                  l10n.fontSizeLabel.toUpperCase(),
                  style: AppTypography.monoSmall,
                ),
                const Spacer(),
                Text(
                  '${prefs.fontSize.round()} px',
                  style: AppTypography.monoSmall.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                IconButton(
                  tooltip: l10n.smaller,
                  onPressed:
                      prefs.fontSize <= ReaderPreferencesEntity.minFontSize
                      ? null
                      : () => cubit.setFontSize(prefs.fontSize - 1),
                  icon: Icon(TablerIcons.minus, size: AppSetting.setWidth(18)),
                ),
                Expanded(
                  child: Slider(
                    value: prefs.fontSize,
                    min: ReaderPreferencesEntity.minFontSize,
                    max: ReaderPreferencesEntity.maxFontSize,
                    divisions: ReaderPreferencesEntity.fontSizeDivisions,
                    label: '${prefs.fontSize.round()}',
                    onChanged: cubit.setFontSize,
                  ),
                ),
                IconButton(
                  tooltip: l10n.larger,
                  onPressed:
                      prefs.fontSize >= ReaderPreferencesEntity.maxFontSize
                      ? null
                      : () => cubit.setFontSize(prefs.fontSize + 1),
                  icon: Icon(TablerIcons.plus, size: AppSetting.setWidth(18)),
                ),
              ],
            ),
            Space.h(AppSpacing.xs),
            FreadSegmentedControl<double>(
              values: ReaderPreferencesEntity.lineHeights,
              labels: ReaderPreferencesEntity.lineHeights
                  .map((h) => h.toStringAsFixed(1))
                  .toList(),
              selected: prefs.lineHeight,
              onChanged: cubit.setLineHeight,
            ),
          ],
        );
      },
    );
  }
}

/// Equal-width 5-column theme swatch row — never wraps 4+1 on 360px+ screens.
class ReaderThemeSwatchRow extends StatelessWidget {
  const ReaderThemeSwatchRow({
    super.key,
    required this.selected,
    required this.platformBrightness,
    required this.onChanged,
  });

  final ReaderThemeMode selected;
  final Brightness platformBrightness;
  final ValueChanged<ReaderThemeMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final systemPalette = ReaderPalette.resolve(
      ReaderThemeMode.system,
      platformBrightness,
    );
    final options = [
      (ReaderThemeMode.dark, l10n.themeDark, ReaderPalette.dark),
      (ReaderThemeMode.oled, l10n.themeOled, ReaderPalette.oled),
      (ReaderThemeMode.sepia, l10n.themeSepia, ReaderPalette.sepia),
      (ReaderThemeMode.light, l10n.themeLight, ReaderPalette.light),
      (ReaderThemeMode.system, l10n.themeSystem, systemPalette),
    ];

    return Row(
      children: [
        for (var i = 0; i < options.length; i++) ...[
          if (i > 0) Space.w(6),
          Expanded(
            child: _ThemeSwatch(
              label: options[i].$2,
              palette: options[i].$3,
              selected: selected == options[i].$1,
              reduceMotion: reduceMotion,
              onTap: () => onChanged(options[i].$1),
            ),
          ),
        ],
      ],
    );
  }
}

class _ThemeSwatch extends StatelessWidget {
  const _ThemeSwatch({
    required this.label,
    required this.palette,
    required this.selected,
    required this.reduceMotion,
    required this.onTap,
  });

  final String label;
  final ReaderPalette palette;
  final bool selected;
  final bool reduceMotion;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        borderRadius: AppRadius.mediumRadius,
        onTap: onTap,
        child: AnimatedContainer(
          duration: reduceMotion ? Duration.zero : AppDurations.fast,
          padding: EdgeInsets.symmetric(
            vertical: AppSpacing.xsH,
            horizontal: AppSpacing.xxsW,
          ),
          decoration: BoxDecoration(
            color: palette.background,
            borderRadius: AppRadius.mediumRadius,
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
              width: selected ? 1.6 : 1,
            ),
          ),
          child: Column(
            children: [
              Text(
                'Aa',
                style: TextStyle(
                  fontFamily: AppTypography.displayFamily,
                  fontSize: AppSetting.setFontSize(15),
                  fontWeight: FontWeight.w600,
                  color: palette.textPrimary,
                ),
              ),
              Space.h(3),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  style: TextStyle(
                    fontFamily: AppTypography.monoFamily,
                    fontSize: AppSetting.setFontSize(8.5),
                    color: palette.textSecondary,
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

/// Equal-width 4-column font selector matching the design system (replaces
/// Material `ChoiceChip`).
class ReaderFontPickerRow extends StatelessWidget {
  const ReaderFontPickerRow({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final ReaderFontFamily selected;
  final ValueChanged<ReaderFontFamily> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final fonts = [
      (ReaderFontFamily.sans, l10n.fontSans),
      (ReaderFontFamily.serif, l10n.fontSerif),
      (ReaderFontFamily.grotesk, l10n.fontGrotesk),
      (ReaderFontFamily.mono, l10n.fontMono),
    ];

    return Row(
      children: [
        for (var i = 0; i < fonts.length; i++) ...[
          if (i > 0) Space.w(6),
          Expanded(
            child: Semantics(
              button: true,
              selected: selected == fonts[i].$1,
              label: fonts[i].$2,
              child: InkWell(
                borderRadius: AppRadius.mediumRadius,
                onTap: () => onChanged(fonts[i].$1),
                child: AnimatedContainer(
                  duration: reduceMotion ? Duration.zero : AppDurations.fast,
                  padding: EdgeInsets.symmetric(
                    vertical: AppSetting.setHeight(10),
                    horizontal: AppSpacing.xxsW,
                  ),
                  decoration: BoxDecoration(
                    color: selected == fonts[i].$1
                        ? AppColors.primarySurface
                        : AppColors.surfaceContainer,
                    borderRadius: AppRadius.mediumRadius,
                    border: Border.all(
                      color: selected == fonts[i].$1
                          ? AppColors.primary
                          : AppColors.border,
                      width: selected == fonts[i].$1 ? 1.4 : 1,
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Aa',
                        style: TextStyle(
                          fontFamily: fonts[i].$1.assetFamily,
                          fontSize: AppSetting.setFontSize(16),
                          fontWeight: FontWeight.w600,
                          color: selected == fonts[i].$1
                              ? AppColors.primary
                              : AppColors.textPrimary,
                        ),
                      ),
                      Space.h(2),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          fonts[i].$2,
                          maxLines: 1,
                          style: AppTypography.monoSmall.copyWith(
                            fontSize: AppSetting.setFontSize(9.5),
                            color: selected == fonts[i].$1
                                ? AppColors.textPrimary
                                : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
