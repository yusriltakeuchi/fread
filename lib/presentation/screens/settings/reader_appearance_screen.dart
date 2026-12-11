import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/settings/reader_settings_cubit.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/design_system/reader_palette.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/extensions/state_ext.dart';
import 'package:fread/domain/entities/settings/settings_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/presentation/widgets/article/fread_image.dart';
import 'package:fread/presentation/widgets/article/quick_reader_appearance_sheet.dart';
import 'package:fread/presentation/widgets/common/fread_badge.dart';
import 'package:fread/presentation/widgets/common/fread_controls.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

@RoutePage()
class ReaderAppearanceScreen extends StatelessWidget {
  const ReaderAppearanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final prefs = context.watch<ReaderSettingsCubit>().state.current;
    final cubit = context.read<ReaderSettingsCubit>();
    final platformBrightness = MediaQuery.platformBrightnessOf(context);
    final palette = ReaderPalette.resolve(prefs.themeMode, platformBrightness);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: l10n.back,
          onPressed: () => context.router.maybePop(),
          icon: const Icon(TablerIcons.arrowLeft),
        ),
        title: Text(l10n.appearance),
        actions: [
          TextButton(
            onPressed: cubit.reset,
            child: Text(l10n.resetDefaults),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.screenHorizontalW,
          AppSpacing.smH,
          AppSpacing.screenHorizontalW,
          AppSpacing.xxlH,
        ),
        children: [
          _preview(context, palette, prefs),
          Space.h(AppSpacing.lg),
          FreadSectionHeader(title: l10n.readingTheme),
          ReaderThemeSwatchRow(
            selected: prefs.themeMode,
            platformBrightness: platformBrightness,
            onChanged: cubit.setTheme,
          ),
          Space.h(AppSpacing.lg),
          FreadSectionHeader(title: l10n.font),
          ReaderFontPickerRow(
            selected: prefs.fontFamily,
            onChanged: cubit.setFont,
          ),
          Space.h(AppSpacing.lg),
          FreadSectionHeader(
            title: l10n.fontSizeLabel,
            trailing: Text(
              '${prefs.fontSize.round()} px',
              style: AppTypography.monoSmall.copyWith(color: AppColors.primary),
            ),
          ),
          Row(
            children: [
              IconButton(
                tooltip: l10n.smaller,
                onPressed: prefs.fontSize <= ReaderPreferencesEntity.minFontSize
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
                onPressed: prefs.fontSize >= ReaderPreferencesEntity.maxFontSize
                    ? null
                    : () => cubit.setFontSize(prefs.fontSize + 1),
                icon: Icon(TablerIcons.plus, size: AppSetting.setWidth(18)),
              ),
            ],
          ),
          Space.h(AppSpacing.md),
          FreadSectionHeader(title: l10n.lineHeight),
          FreadSegmentedControl<double>(
            values: ReaderPreferencesEntity.lineHeights,
            labels: ReaderPreferencesEntity.lineHeights
                .map((height) => height.toStringAsFixed(1))
                .toList(),
            selected: prefs.lineHeight,
            onChanged: cubit.setLineHeight,
          ),
          Space.h(AppSpacing.lg),
          FreadSectionHeader(title: l10n.alignment),
          FreadSegmentedControl<ReaderTextAlign>(
            values: ReaderTextAlign.values,
            labels: [l10n.left, l10n.justify],
            selected: prefs.textAlign,
            onChanged: cubit.setTextAlign,
          ),
          Space.h(AppSpacing.lg),
          Container(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.mdW),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: AppRadius.largeRadius,
              border: Border.all(color: AppColors.border),
            ),
            child: FreadSettingRow(
              label: l10n.showProgress,
              icon: TablerIcons.adjustments,
              trailing: Switch.adaptive(
                value: prefs.showProgress,
                onChanged: cubit.setShowProgress,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _preview(
    BuildContext context,
    ReaderPalette palette,
    ReaderPreferencesEntity prefs,
  ) {
    final l10n = context.l10n;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final align = prefs.textAlign == ReaderTextAlign.justify
        ? TextAlign.justify
        : TextAlign.start;
    final titleFamily = prefs.fontFamily == ReaderFontFamily.serif
        ? AppTypography.serifFamily
        : AppTypography.displayFamily;
    final scaledBody = AppSetting.setFontSize(prefs.fontSize);
    final bodyStyle = TextStyle(
      fontFamily: prefs.fontFamily.assetFamily,
      fontSize: scaledBody,
      height: prefs.lineHeight,
      color: palette.textPrimary,
    );

    final card = AnimatedContainer(
      duration: reduceMotion ? Duration.zero : AppDurations.normal,
      padding: EdgeInsets.all(AppSpacing.lgW),
      decoration: BoxDecoration(
        color: palette.background,
        borderRadius: AppRadius.largeRadius,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${l10n.appName}.',
            style: TextStyle(
              fontFamily: titleFamily,
              fontSize: FreadReaderScale.title(scaledBody),
              fontWeight: FontWeight.w700,
              color: palette.textPrimary,
              height: 1.18,
              letterSpacing: -0.4,
            ),
          ),
          Space.h(AppSpacing.sm),
          Text(l10n.previewParagraph1, textAlign: align, style: bodyStyle),
          SizedBox(
            height: FreadReaderScale.paragraphGap(scaledBody).toDouble(),
          ),
          Text(l10n.previewParagraph2, textAlign: align, style: bodyStyle),
        ],
      ),
    );

    final media = MediaQuery.of(context);
    final scaler = prefs.themeMode == ReaderThemeMode.system
        ? media.textScaler.clamp(minScaleFactor: 0.85, maxScaleFactor: 1.35)
        : TextScaler.noScaling;
    return MediaQuery(
      data: media.copyWith(textScaler: scaler),
      child: card,
    );
  }
}
