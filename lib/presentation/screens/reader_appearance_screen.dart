import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/reader_settings_cubit.dart';
import 'package:fread/application/states/app_states.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/design_system/reader_palette.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/domain/entities/settings/settings_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/presentation/widgets/fread_badge.dart';
import 'package:fread/presentation/widgets/fread_controls.dart';
import 'package:fread/presentation/widgets/fread_overlays.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

@RoutePage()
class ReaderAppearanceScreen extends StatelessWidget {
  const ReaderAppearanceScreen({super.key});

  static const _sample =
      'The best writing disappears behind the words. Adjust the page until '
      'the text feels effortless, then get back to reading.';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = context.watch<ReaderSettingsCubit>().state;
    final prefs = state.when(
      initial: (prefs) => prefs,
      ready: (prefs) => prefs,
      failure: (_, prefs) => prefs,
    );
    final cubit = context.read<ReaderSettingsCubit>();
    final palette = ReaderPalette.resolve(
      prefs.themeMode,
      MediaQuery.platformBrightnessOf(context),
    );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: l10n.cancel,
          onPressed: () => context.router.maybePop(),
          icon: const Icon(TablerIcons.arrowLeft),
        ),
        title: Text(l10n.appearance),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenHorizontal,
          AppSpacing.sm,
          AppSpacing.screenHorizontal,
          AppSpacing.xxl,
        ),
        children: [
          _preview(palette, prefs),
          const SizedBox(height: AppSpacing.lg),
          const FreadSectionHeader(title: 'Theme'),
          _themeGrid(context, prefs, palette),
          const SizedBox(height: AppSpacing.lg),
          const FreadSectionHeader(title: 'Typeface'),
          _fontRow(context, cubit, prefs),
          const SizedBox(height: AppSpacing.lg),
          FreadSectionHeader(
            title: l10n.fontSizeLabel,
            trailing: Text(
              '${prefs.fontSize.round()}',
              style: AppTypography.monoSmall.copyWith(color: AppColors.primary),
            ),
          ),
          Row(
            children: [
              IconButton(
                tooltip: context.l10n.smaller,
                onPressed: prefs.fontSize <= ReaderPreferencesEntity.minFontSize
                    ? null
                    : () => cubit.setFontSize(prefs.fontSize - 1),
                icon: const Icon(TablerIcons.minus, size: 18),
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
                tooltip: context.l10n.larger,
                onPressed: prefs.fontSize >= ReaderPreferencesEntity.maxFontSize
                    ? null
                    : () => cubit.setFontSize(prefs.fontSize + 1),
                icon: const Icon(TablerIcons.plus, size: 18),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          const FreadSectionHeader(title: 'Line height'),
          FreadSegmentedControl<double>(
            values: ReaderPreferencesEntity.lineHeights,
            labels: ReaderPreferencesEntity.lineHeights
                .map((height) => height.toStringAsFixed(1))
                .toList(),
            selected: prefs.lineHeight,
            onChanged: cubit.setLineHeight,
          ),
          const SizedBox(height: AppSpacing.lg),
          const FreadSectionHeader(title: 'Alignment'),
          FreadSegmentedControl<ReaderTextAlign>(
            values: ReaderTextAlign.values,
            labels: [l10n.left, l10n.justify],
            selected: prefs.textAlign,
            onChanged: cubit.setTextAlign,
          ),
          const SizedBox(height: AppSpacing.lg),
          FreadGroup(
            title: l10n.settingsReading,
            children: [
              FreadSettingRow(
                label: l10n.showProgress,
                icon: TablerIcons.adjustments,
                trailing: Switch.adaptive(
                  value: prefs.showProgress,
                  onChanged: cubit.setShowProgress,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          FreadButton(
            label: l10n.resetDefaults,
            onPressed: cubit.reset,
            icon: TablerIcons.refresh,
            variant: FreadButtonVariant.secondary,
            expand: true,
          ),
        ],
      ),
    );
  }

  Widget _preview(ReaderPalette palette, ReaderPreferencesEntity prefs) {
    return AnimatedContainer(
      duration: AppDurations.normal,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: palette.background,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Fread.',
            style: TextStyle(
              fontFamily: AppTypography.displayFamily,
              fontSize: prefs.fontSize + 6,
              fontWeight: FontWeight.w700,
              color: palette.textPrimary,
              height: 1.2,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            _sample,
            textAlign: prefs.textAlign == ReaderTextAlign.justify
                ? TextAlign.justify
                : TextAlign.start,
            style: TextStyle(
              fontFamily: prefs.fontFamily.assetFamily,
              fontSize: prefs.fontSize,
              height: prefs.lineHeight,
              color: palette.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _themeGrid(
    BuildContext context,
    ReaderPreferencesEntity prefs,
    ReaderPalette active,
  ) {
    final l10n = context.l10n;
    final options = [
      (ReaderThemeMode.system, l10n.themeSystem, ReaderPalette.dark),
      (ReaderThemeMode.light, l10n.themeLight, ReaderPalette.light),
      (ReaderThemeMode.dark, l10n.themeDark, ReaderPalette.dark),
      (ReaderThemeMode.sepia, l10n.themeSepia, ReaderPalette.sepia),
      (ReaderThemeMode.oled, l10n.themeOled, ReaderPalette.oled),
    ];
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: [
        for (final (mode, label, palette) in options)
          Semantics(
            button: true,
            selected: prefs.themeMode == mode,
            child: InkWell(
              borderRadius: BorderRadius.circular(AppRadius.md),
              onTap: () => context.read<ReaderSettingsCubit>().setTheme(mode),
              child: AnimatedContainer(
                duration: AppDurations.fast,
                width: 74,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: palette.background,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(
                    color: prefs.themeMode == mode
                        ? AppColors.primary
                        : AppColors.border,
                    width: prefs.themeMode == mode ? 1.6 : 1,
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      height: 26,
                      alignment: Alignment.center,
                      child: Text(
                        'Aa',
                        style: TextStyle(
                          fontFamily: AppTypography.displayFamily,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: palette.textPrimary,
                        ),
                      ),
                    ),
                    Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: AppTypography.monoFamily,
                        fontSize: 8.5,
                        color: palette.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _fontRow(
    BuildContext context,
    ReaderSettingsCubit cubit,
    ReaderPreferencesEntity prefs,
  ) {
    final l10n = context.l10n;
    final fonts = [
      (ReaderFontFamily.sans, l10n.fontSans),
      (ReaderFontFamily.serif, l10n.fontSerif),
      (ReaderFontFamily.grotesk, l10n.fontGrotesk),
      (ReaderFontFamily.mono, l10n.fontMono),
    ];
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: [
        for (final (family, label) in fonts)
          ChoiceChip(
            label: Text(label),
            selected: prefs.fontFamily == family,
            onSelected: (_) => cubit.setFont(family),
          ),
      ],
    );
  }
}
