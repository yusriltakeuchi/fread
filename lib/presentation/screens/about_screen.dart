import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:fread/config/app_config.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/presentation/widgets/fread_badge.dart';
import 'package:fread/presentation/widgets/fread_brand.dart';
import 'package:fread/presentation/widgets/fread_overlays.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';
import 'package:url_launcher/url_launcher.dart';

@RoutePage()
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<void> _open(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: context.l10n.back,
          onPressed: () => context.router.maybePop(),
          icon: const Icon(TablerIcons.arrowLeft),
        ),
        title: Text(l10n.about),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenHorizontal,
          AppSpacing.lg,
          AppSpacing.screenHorizontal,
          AppSpacing.xxl,
        ),
        children: [
          Center(
            child: Column(
              children: [
                const FreadMark(size: 64),
                const SizedBox(height: AppSpacing.sm),
                const FreadWordmark(size: 28),
                const SizedBox(height: AppSpacing.xxs),
                FreadTagline(text: l10n.tagline),
                const SizedBox(height: AppSpacing.sm),
                const FreadBadge(
                  label: 'v${AppConfig.version}+${AppConfig.buildNumber}',
                  tone: FreadBadgeTone.primary,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            l10n.contentDisclaimer,
            textAlign: TextAlign.center,
            style: AppTypography.bodySecondary,
          ),
          const SizedBox(height: AppSpacing.xl),
          FreadGroup(
            title: l10n.settingsAbout,
            children: [
              FreadSettingRow(
                label: l10n.version,
                value: '${AppConfig.version} (${AppConfig.buildNumber})',
                icon: TablerIcons.infoCircle,
              ),
              FreadSettingRow(
                label: l10n.licenses,
                icon: TablerIcons.fileText,
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: AppConfig.appName,
                  applicationVersion: AppConfig.version,
                  applicationLegalese: '© ${DateTime.now().year} fread',
                ),
              ),
              FreadSettingRow(
                label: l10n.credits,
                value: 'Freedium',
                icon: TablerIcons.heart,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          FreadGroup(
            title: l10n.support,
            children: [
              FreadSettingRow(
                label: l10n.reportBug,
                icon: TablerIcons.bug,
                onTap: () => _open(AppConfig.repositoryUrl),
              ),
              FreadSettingRow(
                label: l10n.support,
                value: AppConfig.supportEmail,
                icon: TablerIcons.mail,
                onTap: () => _open('mailto:${AppConfig.supportEmail}'),
              ),
              FreadSettingRow(
                label: 'fread.id',
                icon: TablerIcons.world,
                onTap: () => _open(AppConfig.websiteUrl),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Center(
            child: Text(
              'No walls.',
              style: AppTypography.monoSmall.copyWith(
                color: AppColors.primary,
                letterSpacing: 2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
