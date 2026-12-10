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
import 'package:fread/presentation/widgets/common/fread_controls.dart';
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
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenHorizontal,
              AppSpacing.md,
              AppSpacing.screenHorizontal,
              96,
            ),
            children: [
              Text(
                l10n.navSettings,
                style: AppTypography.display.copyWith(fontSize: 26),
              ),
              const SizedBox(height: AppSpacing.lg),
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
              const SizedBox(height: AppSpacing.lg),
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
                        const SizedBox(width: AppSpacing.xs),
                        const Icon(
                          TablerIcons.chevronRight,
                          size: 18,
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
              const SizedBox(height: AppSpacing.lg),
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
              const SizedBox(height: AppSpacing.lg),
              FreadGroup(
                title: l10n.settingsGeneral,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.sm,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.language, style: AppTypography.body),
                        const SizedBox(height: AppSpacing.xs),
                        FreadSegmentedControl<String>(
                          values: const ['system', 'id', 'en'],
                          labels: [l10n.themeSystem, 'ID', 'EN'],
                          selected: settings.localeCode == 'id'
                              ? 'id'
                              : settings.localeCode == 'en'
                              ? 'en'
                              : 'system',
                          onChanged: _setLocale,
                        ),
                      ],
                    ),
                  ),
                  if (Platform.isAndroid)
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
              const SizedBox(height: AppSpacing.lg),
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
              const SizedBox(height: AppSpacing.xl),
              Column(
                children: [
                  const FreadWordmark(size: 18),
                  const SizedBox(height: AppSpacing.xs),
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
}
