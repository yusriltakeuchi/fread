import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/app_settings_cubit.dart';
import 'package:fread/application/cubits/library_cubit.dart';
import 'package:fread/application/cubits/mirror_cubit.dart';
import 'package:fread/application/cubits/reader_settings_cubit.dart';
import 'package:fread/application/states/app_states.dart';
import 'package:fread/application/states/library_states.dart';
import 'package:fread/config/app_config.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/presentation/widgets/fread_brand.dart';
import 'package:fread/presentation/widgets/fread_controls.dart';
import 'package:fread/presentation/widgets/fread_overlays.dart';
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
    final settingsCubit = context.watch<AppSettingsCubit>();
    final readerState = context.watch<ReaderSettingsCubit>().state;
    final settings = settingsCubit.state.when(
      initial: (settings) => settings,
      loading: (settings) => settings,
      ready: (settings) => settings,
      failure: (_, settings) => settings,
    );
    final prefs = readerState.when(
      initial: (prefs) => prefs,
      ready: (prefs) => prefs,
      failure: (_, prefs) => prefs,
    );
    final libraryCount = context.watch<LibraryCubit>().state.when(
      initial: (data) => data.offlineCount,
      loading: (data) => data.offlineCount,
      loaded: (data) => data.offlineCount,
      empty: (data) => data.offlineCount,
      failure: (_, data) => data.offlineCount,
    );
    final mirrorState = context.watch<MirrorCubit>().state;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenHorizontal,
            AppSpacing.md,
            AppSpacing.screenHorizontal,
            AppSpacing.xxl,
          ),
          children: [
            Text(
              l10n.navSettings,
              style: AppTypography.display.copyWith(fontSize: 26),
            ),
            const SizedBox(height: AppSpacing.md),
            _language(l10n, settings.localeCode),
            const SizedBox(height: AppSpacing.lg),
            FreadGroup(
              title: l10n.settingsReading,
              children: [
                FreadSettingRow(
                  label: l10n.readingTheme,
                  value: _themeLabel(prefs.themeMode, l10n),
                  icon: TablerIcons.palette,
                  onTap: () =>
                      context.router.push(const ReaderAppearanceRoute()),
                ),
                FreadSettingRow(
                  label: l10n.fontSizeLabel,
                  value: '${prefs.fontSize.round()}',
                  icon: TablerIcons.typography,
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
                  value: _mirrorLabel(mirrorState, l10n),
                  icon: TablerIcons.server,
                  onTap: () => context.router.push(const MirrorSettingsRoute()),
                ),
                FreadSettingRow(
                  label: l10n.automaticFallback,
                  icon: TablerIcons.refresh,
                  trailing: Switch.adaptive(
                    value: settings.autoFallback,
                    onChanged: (value) async {
                      final settingsCubit = context.read<AppSettingsCubit>();
                      final mirrorCubit = context.read<MirrorCubit>();
                      await settingsCubit.setAutoFallback(value);
                      await mirrorCubit.setAutoFallback(value);
                    },
                  ),
                ),
                FreadSettingRow(
                  label: l10n.autoOpenShared,
                  icon: TablerIcons.share,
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
              title: l10n.settingsStorage,
              children: [
                FreadSettingRow(
                  label: l10n.offline,
                  value: '$libraryCount',
                  icon: TablerIcons.download,
                  onTap: () =>
                      context.router.push(const StorageSettingsRoute()),
                ),
                FreadSettingRow(
                  label: l10n.cacheBudget,
                  value: '${settings.cacheBudgetMb} MB',
                  icon: TablerIcons.database,
                  onTap: () =>
                      context.router.push(const StorageSettingsRoute()),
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
                  label: l10n.reportBug,
                  icon: TablerIcons.bug,
                  onTap: () => context.router.push(const AboutRoute()),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            _footer(l10n),
          ],
        ),
      ),
    );
  }

  Widget _language(dynamic l10n, String localeCode) {
    return FreadGroup(
      title: l10n.language,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: FreadSegmentedControl<String>(
            values: const ['en', 'id'],
            labels: const ['English', 'Indonesia'],
            selected: localeCode == 'id' ? 'id' : 'en',
            onChanged: _setLocale,
          ),
        ),
      ],
    );
  }

  Widget _footer(dynamic l10n) {
    return Column(
      children: [
        const FreadMark(size: 34),
        const SizedBox(height: AppSpacing.xs),
        const FreadWordmark(size: 20),
        const SizedBox(height: AppSpacing.xxs),
        FreadTagline(text: l10n.tagline),
        const SizedBox(height: AppSpacing.sm),
        Text(
          l10n.contentDisclaimer,
          textAlign: TextAlign.center,
          style: AppTypography.caption.copyWith(color: AppColors.textTertiary),
        ),
      ],
    );
  }

  String _themeLabel(dynamic mode, dynamic l10n) {
    switch ('$mode') {
      case 'ReaderThemeMode.light':
        return l10n.themeLight;
      case 'ReaderThemeMode.dark':
        return l10n.themeDark;
      case 'ReaderThemeMode.sepia':
        return l10n.themeSepia;
      case 'ReaderThemeMode.oled':
        return l10n.themeOled;
      default:
        return l10n.themeSystem;
    }
  }

  String _mirrorLabel(MirrorState state, dynamic l10n) {
    final data = state.when(
      initial: (data) => data,
      loading: (data) => data,
      ready: (data) => data,
      failure: (_, data) => data,
    );
    final id = data.preferredId;
    if (id == null) return l10n.auto;
    return data.healthFor(id)?.mirrorId ?? id;
  }
}
