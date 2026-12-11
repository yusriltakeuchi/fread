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
import 'package:fread/core/extensions/state_ext.dart';
import 'package:fread/domain/entities/mirror/mirror_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/presentation/widgets/common/fread_brand.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

@RoutePage()
class MirrorSettingsScreen extends StatelessWidget {
  const MirrorSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<MirrorCubit, MirrorState>(
      listenWhen: (previous, current) => previous != current,
      listener: (context, state) {
        state.maybeWhen(
          failure: (failure, _) =>
              showFreadSnackBar(context, context.failureMessage(failure)),
          orElse: () {},
        );
      },
      builder: (context, state) {
        final data = state.current;
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              tooltip: l10n.back,
              onPressed: () => context.router.maybePop(),
              icon: const Icon(TablerIcons.arrowLeft),
            ),
            title: Text(l10n.primaryMirror),
            actions: [
              if (data.isBusy)
                TextButton(
                  onPressed: () => context.read<MirrorCubit>().cancelProbe(),
                  child: Text(l10n.cancel),
                )
              else
                TextButton(
                  onPressed: () => context.read<MirrorCubit>().testAll(),
                  child: Text(l10n.testAll),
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
              FreadGroup(
                title: l10n.settingsSource,
                children: [
                  FreadSettingRow(
                    label: l10n.auto,
                    icon: TablerIcons.world,
                    trailing: data.preferredId == null
                        ? Icon(
                            TablerIcons.check,
                            size: AppSetting.setWidth(18),
                            color: AppColors.primary,
                          )
                        : const SizedBox.shrink(),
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
                      onLongPress: () =>
                          context.read<MirrorCubit>().resetHealth(source.id),
                    );
                  }),
                ],
              ),
              Space.h(AppSpacing.lg),
              FreadGroup(
                title: l10n.mirrorBehavior,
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
              Space.h(AppSpacing.md),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.xsW),
                child: Text(
                  l10n.mirrorDisclaimer,
                  style: AppTypography.caption.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
              ),
            ],
          ),
        );
      },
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
    required this.onLongPress,
  });

  final MirrorSourceEntity source;
  final MirrorHealthEntity? health;
  final bool selected;
  final bool busy;
  final VoidCallback onSelect;
  final VoidCallback onTest;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final status = health?.effectiveStatus() ?? MirrorStatus.unknown;
    final statusColor = switch (status) {
      MirrorStatus.healthy => AppColors.success,
      MirrorStatus.degraded => AppColors.warning,
      MirrorStatus.down => AppColors.error,
      MirrorStatus.unknown => AppColors.textTertiary,
    };

    final meta = <String>[
      source.displayUrl,
      if (health?.latencyMs != null) '${health!.latencyMs} ms',
      if (source.kind == MirrorKind.web) l10n.webBadge,
    ];

    final spinnerSize = AppSetting.setWidth(18);
    return InkWell(
      onTap: onSelect,
      onLongPress: onLongPress,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSetting.setHeight(10)),
        child: Row(
          children: [
            Icon(
              selected ? TablerIcons.circleCheck : TablerIcons.server,
              size: AppSetting.setWidth(18),
              color: selected ? AppColors.primary : AppColors.textTertiary,
            ),
            Space.w(AppSpacing.sm),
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
                      Space.w(AppSpacing.xs),
                      FreadStatusDot(
                        label: l10n.mirrorStatusLabel(status),
                        color: statusColor,
                      ),
                    ],
                  ),
                  Space.h(2),
                  Text(
                    meta.join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.monoSmall,
                  ),
                  if (health?.lastErrorMessage != null) ...[
                    Space.h(2),
                    Text(
                      health!.lastErrorMessage!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.monoSmall.copyWith(
                        color: AppColors.warning,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (busy)
              Padding(
                padding: EdgeInsets.all(AppSpacing.smW),
                child: SizedBox(
                  width: spinnerSize,
                  height: spinnerSize,
                  child: const CircularProgressIndicator(strokeWidth: 2),
                ),
              )
            else
              IconButton(
                tooltip: l10n.testMirror,
                onPressed: onTest,
                icon: Icon(
                  TablerIcons.playerPlay,
                  size: AppSetting.setWidth(17),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
