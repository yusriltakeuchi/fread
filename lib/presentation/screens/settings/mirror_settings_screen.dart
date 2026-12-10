import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/mirror/mirror_cubit.dart';
import 'package:fread/application/states/library/library_states.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/utils/date_utils.dart';
import 'package:fread/domain/entities/mirror/mirror_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/presentation/widgets/common/fread_badge.dart';
import 'package:fread/presentation/widgets/common/fread_controls.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:fread/presentation/widgets/feedback/fread_states.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

@RoutePage()
class MirrorSettingsScreen extends StatelessWidget {
  const MirrorSettingsScreen({super.key});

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
        title: Text(l10n.primaryMirror),
      ),
      body: BlocConsumer<MirrorCubit, MirrorState>(
        listenWhen: (previous, current) => previous != current,
        listener: (context, state) {
          state.maybeWhen(
            failure: (failure, _) =>
                showFreadSnackBar(context, context.failureMessage(failure)),
            orElse: () {},
          );
        },
        builder: (context, state) {
          final data = state.when(
            initial: (data) => data,
            loading: (data) => data,
            ready: (data) => data,
            failure: (_, data) => data,
          );
          return ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenHorizontal,
              AppSpacing.sm,
              AppSpacing.screenHorizontal,
              AppSpacing.xxl,
            ),
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.settingsSource,
                      style: AppTypography.headline,
                    ),
                  ),
                  if (data.isBusy)
                    FreadButton(
                      label: l10n.cancel,
                      onPressed: () =>
                          context.read<MirrorCubit>().cancelProbe(),
                      icon: TablerIcons.x,
                      variant: FreadButtonVariant.secondary,
                    )
                  else
                    FreadButton(
                      label: l10n.testAll,
                      onPressed: () => context.read<MirrorCubit>().testAll(),
                      icon: TablerIcons.refresh,
                      variant: FreadButtonVariant.secondary,
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              FreadGroup(
                title: l10n.primaryMirror,
                children: [
                  FreadSettingRow(
                    label: l10n.auto,
                    icon: TablerIcons.world,
                    trailing: Icon(
                      data.preferredId == null
                          ? TablerIcons.check
                          : TablerIcons.chevronRight,
                      size: 18,
                      color: data.preferredId == null
                          ? AppColors.primary
                          : AppColors.textTertiary,
                    ),
                    onTap: () => context.read<MirrorCubit>().setPreferred(null),
                  ),
                  ...Endpoint.mirrorCatalog.map((source) {
                    final health = data.healthFor(source.id);
                    final isDown = health?.status == MirrorStatus.down;
                    return _MirrorRow(
                      source: source,
                      health: health,
                      selected: data.preferredId == source.id,
                      busy: data.testingAll || data.testingId == source.id,
                      onSelect: () {
                        context.read<MirrorCubit>().setPreferred(source.id);
                        if (isDown) {
                          showFreadSnackBar(context, l10n.mirrorDownWarning);
                        }
                      },
                      onTest: () =>
                          context.read<MirrorCubit>().testOne(source.id),
                      onReset: () =>
                          context.read<MirrorCubit>().resetHealth(source.id),
                    );
                  }),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              FreadGroup(
                title: l10n.settingsSource,
                children: [
                  FreadSettingRow(
                    label: l10n.automaticFallback,
                    icon: TablerIcons.refresh,
                    trailing: Switch.adaptive(
                      value: data.autoFallback,
                      onChanged: (value) =>
                          context.read<MirrorCubit>().setAutoFallback(value),
                    ),
                  ),
                  FreadSettingRow(
                    label: l10n.resetHealth,
                    icon: TablerIcons.adjustments,
                    onTap: () => context.read<MirrorCubit>().resetHealth(),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              FreadBanner(
                icon: TablerIcons.infoCircle,
                message: l10n.mirrorDisclaimer,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _MirrorRow extends StatelessWidget {
  const _MirrorRow({
    required this.source,
    required this.health,
    required this.selected,
    required this.busy,
    required this.onSelect,
    required this.onTest,
    required this.onReset,
  });

  final MirrorSourceEntity source;
  final MirrorHealthEntity? health;
  final bool selected;
  final bool busy;
  final VoidCallback onSelect;
  final VoidCallback onTest;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final status = health?.effectiveStatus() ?? MirrorStatus.unknown;
    final (label, tone) = switch (status) {
      MirrorStatus.healthy => (l10n.statusHealthy, FreadBadgeTone.success),
      MirrorStatus.degraded => (l10n.statusDegraded, FreadBadgeTone.warning),
      MirrorStatus.down => (l10n.statusDown, FreadBadgeTone.danger),
      MirrorStatus.unknown => (l10n.statusUnknown, FreadBadgeTone.neutral),
    };
    return InkWell(
      onTap: onSelect,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        child: Row(
          children: [
            Icon(
              selected ? TablerIcons.circleCheck : TablerIcons.server,
              size: 18,
              color: selected ? AppColors.primary : AppColors.textTertiary,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          source.name,
                          style: AppTypography.body,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      FreadBadge(label: label, tone: tone),
                      if (source.kind == MirrorKind.web) ...[
                        const SizedBox(width: 4),
                        FreadBadge(
                          label: l10n.webBadge,
                          tone: FreadBadgeTone.neutral,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    [
                      source.displayUrl,
                      if (health?.latencyMs != null) '${health!.latencyMs} ms',
                      if (health?.lastSuccessAt != null)
                        DateUtilsFread.relative(
                          health!.lastSuccessAt,
                          locale: l10n.localeName,
                        ),
                    ].join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.monoSmall,
                  ),
                  if (health?.lastErrorMessage != null) ...[
                    const SizedBox(height: 2),
                    Tooltip(
                      message: health!.lastErrorMessage!,
                      child: Text(
                        health!.lastErrorMessage!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.monoSmall.copyWith(
                          color: AppColors.warning,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (busy)
              const Padding(
                padding: EdgeInsets.all(12),
                child: SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              )
            else
              IconButton(
                tooltip: l10n.testMirror,
                onPressed: onTest,
                icon: const Icon(TablerIcons.playerPlay, size: 17),
              ),
            IconButton(
              tooltip: l10n.resetHealth,
              onPressed: onReset,
              icon: const Icon(TablerIcons.refresh, size: 17),
            ),
          ],
        ),
      ),
    );
  }
}
