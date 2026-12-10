import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/mirror/mirror_cubit.dart';
import 'package:fread/application/states/library/library_states.dart';
import 'package:fread/config/app_config.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/presentation/widgets/common/fread_badge.dart';
import 'package:fread/presentation/widgets/common/fread_brand.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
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

  /// Copies privacy-safe diagnostics (version, selected mirror, health status,
  /// last error codes — NEVER full article URLs per `FEATURES.md §18`).
  Future<void> _copyDiagnostics(BuildContext context) async {
    final mirrorState = context.read<MirrorCubit>().state;
    final data = mirrorState.when(
      initial: (d) => d,
      loading: (d) => d,
      ready: (d) => d,
      failure: (_, d) => d,
    );
    final lines = <String>[
      'app: ${AppConfig.appName} v${AppConfig.version}+${AppConfig.buildNumber}',
      'flavor: ${EnvConfig.currentFlavor.name}',
      'preferred_mirror: ${data.preferredId ?? 'auto'}',
      'auto_fallback: ${data.autoFallback}',
      for (final h in data.health)
        'mirror[${h.mirrorId}]: status=${h.effectiveStatus().name}, '
            'failures=${h.consecutiveFailures}, '
            'latency_ms=${h.latencyMs ?? '-'}, '
            'last_error=${h.lastErrorCode?.name ?? 'none'}',
    ];
    await Clipboard.setData(ClipboardData(text: lines.join('\n')));
    if (!context.mounted) return;
    showFreadSnackBar(context, context.l10n.diagnosticsCopied);
  }

  Future<void> _showSupportDialog(BuildContext context) async {
    final l10n = context.l10n;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.support),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.supportDialogBody, style: AppTypography.bodySecondary),
            const SizedBox(height: AppSpacing.md),
            FreadSheetAction(
              icon: TablerIcons.star,
              label: l10n.rateApp,
              onTap: () {
                Navigator.of(dialogContext).pop();
                _open(AppConfig.websiteUrl);
              },
            ),
            FreadSheetAction(
              icon: TablerIcons.bug,
              label: l10n.reportBug,
              onTap: () {
                Navigator.of(dialogContext).pop();
                _open(AppConfig.repositoryUrl);
              },
            ),
            FreadSheetAction(
              icon: TablerIcons.mail,
              label: AppConfig.supportEmail,
              onTap: () {
                Navigator.of(dialogContext).pop();
                _open('mailto:${AppConfig.supportEmail}');
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.close),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: l10n.back,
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
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          TablerIcons.heart,
                          size: 18,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Text(l10n.credits, style: AppTypography.body),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Padding(
                      padding: const EdgeInsets.only(left: 34),
                      child: Text(
                        l10n.creditsSummary,
                        style: AppTypography.caption,
                      ),
                    ),
                  ],
                ),
              ),
              FreadSettingRow(
                label: l10n.licenses,
                icon: TablerIcons.fileText,
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: AppConfig.appName,
                  applicationVersion: AppConfig.version,
                  applicationLegalese:
                      '© ${DateTime.now().year} ${AppConfig.appName}',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          FreadGroup(
            title: l10n.support,
            children: [
              FreadSettingRow(
                label: l10n.support,
                icon: TablerIcons.lifebuoy,
                onTap: () => _showSupportDialog(context),
              ),
              FreadSettingRow(
                label: l10n.reportBug,
                icon: TablerIcons.bug,
                onTap: () => _open(AppConfig.repositoryUrl),
              ),
              FreadSettingRow(
                label: l10n.diagnostics,
                icon: TablerIcons.clipboard,
                onTap: () => _copyDiagnostics(context),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Center(child: FreadTagline(text: l10n.tagline)),
        ],
      ),
    );
  }
}
