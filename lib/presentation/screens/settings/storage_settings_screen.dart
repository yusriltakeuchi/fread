import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/library/library_cubit.dart';
import 'package:fread/application/cubits/settings/app_settings_cubit.dart';
import 'package:fread/application/states/library/library_states.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/extensions/state_ext.dart';
import 'package:fread/core/networks/failure.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/domain/entities/library/download_models.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:fread/presentation/widgets/feedback/fread_states.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

@RoutePage()
class StorageSettingsScreen extends StatefulWidget {
  const StorageSettingsScreen({super.key});

  @override
  State<StorageSettingsScreen> createState() => _StorageSettingsScreenState();
}

class _StorageSettingsScreenState extends State<StorageSettingsScreen> {
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LibraryCubit>().load();
    });
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _deleteAll(StorageStats stats) async {
    final l10n = context.l10n;
    final confirmed = await showFreadConfirm(
      context,
      title: l10n.deleteAllOffline,
      message:
          '${stats.offlineArticleCount} ${l10n.storageArticles} (${formatBytes(stats.offlineBytes)})',
      confirmLabel: l10n.delete,
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    await _run(() async {
      await context.read<LibraryCubit>().deleteAllOffline();
      if (!mounted) return;
      showFreadSnackBar(context, l10n.deleted);
    });
  }

  Future<void> _deleteNonFavorites(StorageStats stats) async {
    final l10n = context.l10n;
    final confirmed = await showFreadConfirm(
      context,
      title: l10n.deleteNonFavorite,
      message:
          '${stats.nonFavoriteCount} ${l10n.storageArticles} (${formatBytes(stats.nonFavoriteBytes)})',
      confirmLabel: l10n.delete,
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    await _run(() async {
      await context.read<LibraryCubit>().deleteNonFavorites();
      if (!mounted) return;
      showFreadSnackBar(context, l10n.deleted);
    });
  }

  Future<void> _clearCorpus(StorageStats stats) async {
    final l10n = context.l10n;
    final confirmed = await showFreadConfirm(
      context,
      title: l10n.clearCorpus,
      message:
          '${stats.corpusFiles} ${l10n.sitemapsLabel} (${formatBytes(stats.corpusBytes)})',
      confirmLabel: l10n.clear,
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    await _run(() async {
      await context.read<LibraryCubit>().clearCorpusCache();
      if (!mounted) return;
      showFreadSnackBar(context, l10n.deleted);
    });
  }

  Future<void> _clearFeed(StorageStats stats) async {
    final l10n = context.l10n;
    final confirmed = await showFreadConfirm(
      context,
      title: l10n.clearFeed,
      message: '${l10n.storageFeed} (${formatBytes(stats.feedSnapshotBytes)})',
      confirmLabel: l10n.clear,
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    await _run(() async {
      await context.read<LibraryCubit>().clearFeedSnapshot();
      if (!mounted) return;
      showFreadSnackBar(context, l10n.deleted);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final settings = context.watch<AppSettingsCubit>().state.current;
    final libraryState = context.watch<LibraryCubit>().state;
    final isLoading = libraryState.maybeWhen(
      loading: (_) => true,
      orElse: () => false,
    );
    final failure = libraryState.maybeWhen(
      failure: (f, _) => f,
      orElse: () => null as Failure?,
    );
    final library = libraryState.current;
    final stats = library.storageStats;
    final budgetBytes = settings.cacheBudgetMb * 1024 * 1024;
    final usageRatio = budgetBytes <= 0
        ? 0.0
        : (stats.totalBytes / budgetBytes).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: l10n.back,
          onPressed: () => context.router.maybePop(),
          icon: const Icon(TablerIcons.arrowLeft),
        ),
        title: Text(l10n.settingsStorage),
      ),
      body: failure != null && library.offline.isEmpty
          ? FreadErrorState(
              message: context.failureMessage(failure),
              onRetry: () => context.read<LibraryCubit>().load(),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenHorizontal,
                AppSpacing.sm,
                AppSpacing.screenHorizontal,
                AppSpacing.xxl,
              ),
              children: [
                Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            formatBytes(stats.totalBytes),
                            style: AppTypography.headline,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            '/ ${settings.cacheBudgetMb} MB',
                            style: AppTypography.monoSmall,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                        child: LinearProgressIndicator(
                          value: usageRatio,
                          minHeight: 6,
                          backgroundColor: AppColors.border,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        children: [
                          Expanded(
                            child: _MetricCell(
                              label: l10n.storageArticles,
                              value:
                                  '${stats.offlineArticleCount} · ${formatBytes(stats.articlesBytes)}',
                            ),
                          ),
                          Expanded(
                            child: _MetricCell(
                              label: l10n.storageImages,
                              value: formatBytes(stats.imagesBytes),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        children: [
                          Expanded(
                            child: _MetricCell(
                              label: l10n.storageCorpus,
                              value:
                                  '${stats.corpusFiles} · ${formatBytes(stats.corpusBytes)}',
                            ),
                          ),
                          Expanded(
                            child: _MetricCell(
                              label: l10n.storageFeed,
                              value: formatBytes(stats.feedSnapshotBytes),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      const Divider(height: 1),
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        children: [
                          Text(
                            l10n.cacheBudget,
                            style: AppTypography.bodySecondary,
                          ),
                          const Spacer(),
                          Text(
                            '${settings.cacheBudgetMb} MB',
                            style: AppTypography.monoSmall.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      Slider(
                        value: settings.cacheBudgetMb.toDouble().clamp(
                          100,
                          1000,
                        ),
                        min: 100,
                        max: 1000,
                        divisions: 18,
                        label: '${settings.cacheBudgetMb} MB',
                        onChanged: _busy
                            ? null
                            : (value) => context
                                  .read<AppSettingsCubit>()
                                  .setCacheBudget(value.round()),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                FreadGroup(
                  title: l10n.cache,
                  children: [
                    FreadSettingRow(
                      label: l10n.clearCorpus,
                      icon: TablerIcons.world,
                      value: formatBytes(stats.corpusBytes),
                      onTap: _busy ? null : () => _clearCorpus(stats),
                    ),
                    FreadSettingRow(
                      label: l10n.deleteNonFavorite,
                      icon: TablerIcons.filter,
                      value:
                          '${stats.nonFavoriteCount} · ${formatBytes(stats.nonFavoriteBytes)}',
                      onTap: _busy || stats.nonFavoriteCount == 0
                          ? null
                          : () => _deleteNonFavorites(stats),
                    ),
                    FreadSettingRow(
                      label: l10n.clearFeed,
                      icon: TablerIcons.refresh,
                      value: formatBytes(stats.feedSnapshotBytes),
                      onTap: _busy ? null : () => _clearFeed(stats),
                    ),
                    FreadSettingRow(
                      label: l10n.deleteAllOffline,
                      icon: TablerIcons.trash,
                      destructive: true,
                      value: formatBytes(stats.offlineBytes),
                      onTap: _busy || stats.offlineArticleCount == 0
                          ? null
                          : () => _deleteAll(stats),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                  child: Text(
                    l10n.storageFavoritesSafeNote,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                ),
                if (_busy || isLoading) ...[
                  const SizedBox(height: AppSpacing.md),
                  const LinearProgressIndicator(minHeight: 2),
                ],
              ],
            ),
    );
  }
}

class _MetricCell extends StatelessWidget {
  const _MetricCell({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.caption.copyWith(color: AppColors.textTertiary),
        ),
        const SizedBox(height: 2),
        Text(value, style: AppTypography.mono),
      ],
    );
  }
}
