import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/library/library_cubit.dart';
import 'package:fread/application/cubits/mirror/mirror_cubit.dart';
import 'package:fread/application/cubits/settings/app_settings_cubit.dart';
import 'package:fread/application/cubits/settings/reader_settings_cubit.dart';
import 'package:fread/application/states/library/library_states.dart';
import 'package:fread/config/app_config.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/constant/mirror_catalog.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/extensions/state_ext.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/l10n/app_localizations.dart';
import 'package:fread/presentation/widgets/common/fread_brand.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:fread/routing/router.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

@RoutePage()
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MirrorCubit>().load();
      context.read<LibraryCubit>().load();
    });
  }

  Future<void> _setLocale(String code) async {
    final cubit = context.read<AppSettingsCubit>();
    await cubit.setLocale(code);
    if (!mounted) return;
    context.read<MirrorCubit>().load();
  }

  Future<void> _showLanguageSheet(String currentCode) async {
    final l10n = context.l10n;
    final options = <(String code, String title, String subtitle)>[
      ('system', l10n.themeSystem, l10n.followDeviceLanguage),
      ('id', 'Bahasa Indonesia', 'Indonesia'),
      ('en', 'English', 'United States'),
    ];

    await showFreadCustomSheet<void>(
      context,
      title: l10n.language,
      builder: (sheetContext) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < options.length; i++) ...[
            _LanguageOptionTile(
              code: options[i].$1,
              title: options[i].$2,
              subtitle: options[i].$3,
              selected: currentCode == options[i].$1,
              onTap: () {
                Navigator.of(sheetContext).pop();
                if (currentCode != options[i].$1) {
                  _setLocale(options[i].$1);
                }
              },
            ),
            if (i != options.length - 1) Space.h(AppSpacing.xs),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = context.l10n;
    final settings = context.watch<AppSettingsCubit>().state.current;
    final prefs = context.watch<ReaderSettingsCubit>().state.current;
    final storageStats = context.watch<LibraryCubit>().state.current.storageStats;
    final mirrorData = context.watch<MirrorCubit>().state.current;

    final activeMirror =
        MirrorCatalog.byId(Endpoint.mirrorCatalog, mirrorData.preferredId) ??
        Endpoint.mirrorCatalog.first;
    final mirrorStatus =
        mirrorData.healthFor(activeMirror.id)?.effectiveStatus() ??
        MirrorStatus.unknown;
    final mirrorColor = switch (mirrorStatus) {
      MirrorStatus.healthy => AppColors.success,
      MirrorStatus.degraded => AppColors.warning,
      MirrorStatus.down => AppColors.error,
      MirrorStatus.unknown => AppColors.textTertiary,
    };

    return ScaffoldMessenger(
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: ListView(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.screenHorizontalW,
              AppSpacing.mdH,
              AppSpacing.screenHorizontalW,
              AppSetting.setHeight(96),
            ),
            children: [
              Text(
                l10n.navSettings,
                style: AppTypography.display.copyWith(
                  fontSize: AppSetting.setFontSize(26),
                ),
              ),
              Space.h(AppSpacing.lg),
              FreadGroup(
                title: l10n.settingsReading,
                children: [
                  FreadSettingRow(
                    label: l10n.appearance,
                    value:
                        '${_themeLabel(prefs.themeMode, l10n)} · '
                        '${_fontLabel(prefs.fontFamily, l10n)} · '
                        '${prefs.fontSize.round()}',
                    icon: TablerIcons.palette,
                    onTap: () =>
                        context.router.push(const ReaderAppearanceRoute()),
                  ),
                  FreadSettingRow(
                    label: l10n.showProgress,
                    icon: TablerIcons.adjustments,
                    trailing: Switch.adaptive(
                      value: prefs.showProgress,
                      onChanged: (value) => context
                          .read<ReaderSettingsCubit>()
                          .setShowProgress(value),
                    ),
                  ),
                ],
              ),
              Space.h(AppSpacing.lg),
              FreadGroup(
                title: l10n.settingsSource,
                children: [
                  FreadSettingRow(
                    label: l10n.primaryMirror,
                    icon: TablerIcons.server,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FreadStatusDot(
                          label: _mirrorLabel(mirrorData, l10n),
                          color: mirrorColor,
                        ),
                        Space.w(AppSpacing.xs),
                        Icon(
                          TablerIcons.chevronRight,
                          size: AppSetting.setWidth(18),
                          color: AppColors.textTertiary,
                        ),
                      ],
                    ),
                    onTap: () =>
                        context.router.push(const MirrorSettingsRoute()),
                  ),
                  FreadSettingRow(
                    label: l10n.automaticFallback,
                    icon: TablerIcons.refresh,
                    trailing: Switch.adaptive(
                      value: settings.autoFallback,
                      onChanged: (value) =>
                          context.read<MirrorCubit>().setAutoFallback(value),
                    ),
                  ),
                ],
              ),
              Space.h(AppSpacing.lg),
              FreadGroup(
                title: l10n.settingsStorage,
                children: [
                  FreadSettingRow(
                    label: l10n.cache,
                    value:
                        '${formatBytes(storageStats.totalBytes)} / ${settings.cacheBudgetMb} MB',
                    icon: TablerIcons.database,
                    onTap: () =>
                        context.router.push(const StorageSettingsRoute()),
                  ),
                ],
              ),
              Space.h(AppSpacing.lg),
              FreadGroup(
                title: l10n.settingsGeneral,
                children: [
                  Builder(
                    builder: (_) {
                      final localeCode = settings.localeCode == 'id'
                          ? 'id'
                          : settings.localeCode == 'en'
                          ? 'en'
                          : 'system';
                      return FreadSettingRow(
                        label: l10n.language,
                        icon: TablerIcons.language,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (localeCode != 'system') ...[
                              _LanguageFlag(
                                code: localeCode,
                                width: 18,
                                height: 13,
                              ),
                              Space.w(6),
                            ],
                            Text(
                              _languageLabel(localeCode, l10n),
                              style: AppTypography.monoSmall.copyWith(
                                color: AppColors.textTertiary,
                              ),
                            ),
                            Space.w(AppSpacing.xs),
                            Icon(
                              TablerIcons.chevronRight,
                              size: AppSetting.setWidth(18),
                              color: AppColors.textTertiary,
                            ),
                          ],
                        ),
                        onTap: () => _showLanguageSheet(localeCode),
                      );
                    },
                  ),
                  if (Platform.isAndroid || Platform.isIOS)
                    FreadSettingRow(
                      label: l10n.autoOpenShared,
                      icon: TablerIcons.share3,
                      trailing: Switch.adaptive(
                        value: settings.autoOpenSharedUrl,
                        onChanged: (value) => context
                            .read<AppSettingsCubit>()
                            .setAutoOpenShared(value),
                      ),
                    ),
                ],
              ),
              Space.h(AppSpacing.lg),
              FreadGroup(
                title: l10n.settingsAbout,
                children: [
                  FreadSettingRow(
                    label: l10n.about,
                    value: 'v${AppConfig.version}',
                    icon: TablerIcons.infoCircle,
                    onTap: () => context.router.push(const AboutRoute()),
                  ),
                  FreadSettingRow(
                    label: l10n.licenses,
                    icon: TablerIcons.fileText,
                    onTap: () => showLicensePage(
                      context: context,
                      applicationName: AppConfig.appName,
                      applicationVersion: AppConfig.version,
                    ),
                  ),
                ],
              ),
              Space.h(AppSpacing.xl),
              Column(
                children: [
                  const FreadWordmark(size: 18),
                  Space.h(AppSpacing.xs),
                  Text(
                    l10n.contentDisclaimer,
                    textAlign: TextAlign.center,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _themeLabel(ReaderThemeMode mode, AppLocalizations l10n) =>
      switch (mode) {
        ReaderThemeMode.system => l10n.themeSystem,
        ReaderThemeMode.light => l10n.themeLight,
        ReaderThemeMode.dark => l10n.themeDark,
        ReaderThemeMode.sepia => l10n.themeSepia,
        ReaderThemeMode.oled => l10n.themeOled,
      };

  String _fontLabel(ReaderFontFamily font, AppLocalizations l10n) =>
      switch (font) {
        ReaderFontFamily.sans => l10n.fontSans,
        ReaderFontFamily.grotesk => l10n.fontGrotesk,
        ReaderFontFamily.mono => l10n.fontMono,
        ReaderFontFamily.serif => l10n.fontSerif,
      };

  String _mirrorLabel(MirrorData data, AppLocalizations l10n) {
    final id = data.preferredId;
    if (id == null) return l10n.auto;
    return MirrorCatalog.byId(Endpoint.mirrorCatalog, id)?.name ?? id;
  }

  String _languageLabel(String code, AppLocalizations l10n) => switch (code) {
    'id' => 'Indonesia',
    'en' => 'English',
    _ => l10n.themeSystem,
  };
}

class _LanguageOptionTile extends StatelessWidget {
  const _LanguageOptionTile({
    required this.code,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final String code;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? AppColors.primarySurface : AppColors.surfaceContainer,
        borderRadius: AppRadius.mediumRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.mediumRadius,
          child: Container(
            constraints: BoxConstraints(
              minHeight: AppSetting.setHeight(56).clamp(52.0, 64.0),
            ),
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.mdW,
              vertical: AppSpacing.smH,
            ),
            decoration: BoxDecoration(
              borderRadius: AppRadius.mediumRadius,
              border: Border.all(
                color: selected
                    ? AppColors.primary.withValues(alpha: 0.45)
                    : AppColors.border,
              ),
            ),
            child: Row(
              children: [
                _LanguageFlag(code: code, width: 28, height: 20),
                Space.w(AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: AppTypography.body.copyWith(
                          fontWeight: selected
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: selected
                              ? AppColors.primary
                              : AppColors.textPrimary,
                        ),
                      ),
                      Space.h(2),
                      Text(
                        subtitle,
                        style: AppTypography.caption.copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ),
                if (selected) ...[
                  Space.w(AppSpacing.sm),
                  Icon(
                    TablerIcons.check,
                    size: AppSetting.setWidth(18),
                    color: AppColors.primary,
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

class _LanguageFlag extends StatelessWidget {
  const _LanguageFlag({
    required this.code,
    required this.width,
    required this.height,
  });

  final String code;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final w = AppSetting.setWidth(width);
    final h = AppSetting.setHeight(height);
    final radius = BorderRadius.circular(AppSetting.setRadius(4));

    if (code == 'system') {
      return Container(
        width: w,
        height: h,
        decoration: BoxDecoration(
          color: AppColors.surfaceBright,
          borderRadius: radius,
          border: Border.all(color: AppColors.borderStrong),
        ),
        alignment: Alignment.center,
        child: Icon(
          TablerIcons.world,
          size: AppSetting.setWidth(13),
          color: AppColors.textSecondary,
        ),
      );
    }

    return Container(
      width: w,
      height: h,
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: AppColors.borderStrong, width: 0.7),
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: CustomPaint(
          size: Size(w, h),
          painter: _FlagPainter(code: code),
        ),
      ),
    );
  }
}

class _FlagPainter extends CustomPainter {
  const _FlagPainter({required this.code});

  final String code;

  @override
  void paint(Canvas canvas, Size size) {
    if (code == 'id') {
      final red = Paint()..color = const Color(0xFFCE1126);
      final white = Paint()..color = const Color(0xFFFFFFFF);
      canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height / 2), red);
      canvas.drawRect(
        Rect.fromLTWH(0, size.height / 2, size.width, size.height / 2),
        white,
      );
      return;
    }

    // US flag for English: 13 stripes + navy canton with crisp star dots.
    final red = Paint()..color = const Color(0xFFB22234);
    final white = Paint()..color = const Color(0xFFFFFFFF);
    final blue = Paint()..color = const Color(0xFF3C3B6E);
    const stripeCount = 13;
    final stripeH = size.height / stripeCount;
    for (var i = 0; i < stripeCount; i++) {
      canvas.drawRect(
        Rect.fromLTWH(0, i * stripeH, size.width, stripeH + 0.3),
        i.isEven ? red : white,
      );
    }
    final cantonW = size.width * 0.44;
    final cantonH = stripeH * 7;
    canvas.drawRect(Rect.fromLTWH(0, 0, cantonW, cantonH), blue);

    final starRadius = (size.height * 0.032).clamp(0.45, 0.9);
    const rows = 3;
    const cols = 4;
    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        final dx = cantonW * ((c + 0.5) / cols);
        final dy = cantonH * ((r + 0.5) / rows);
        canvas.drawCircle(Offset(dx, dy), starRadius, white);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _FlagPainter oldDelegate) =>
      oldDelegate.code != code;
}
