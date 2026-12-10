import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/library/library_cubit.dart';
import 'package:fread/application/cubits/settings/app_settings_cubit.dart';
import 'package:fread/application/states/app/app_states.dart';
import 'package:fread/application/states/library/library_states.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/networks/failure.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/domain/entities/library/download_models.dart';
import 'package:fread/domain/entities/library/library_entities.dart';
import 'package:fread/presentation/widgets/common/fread_badge.dart';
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
    final settings = context.watch<AppSettingsCubit>().state.when(
      initial: (settings) => settings,
      loading: (settings) => settings,
      ready: (settings) => settings,
      failure: (_, settings) => settings,
    );
    final libraryState = context.watch<LibraryCubit>().state;
    final isLoading = libraryState.maybeWhen(
      loading: (_) => true,
      orElse: () => false,
    );
    final failure = libraryState.maybeWhen(
      failure: (f, _) => f,
      orElse: () => null as Failure?,
    );
    final library = libraryState.when(
      initial: (data) => data,
      loading: (data) => data,
      loaded: (data) => data,
      empty: (data) => data,
      failure: (_, data) => data,
    );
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
                FreadGroup(
                  title: l10n.storageSummary,
                  children: [
                    FreadSettingRow(
                      label: l10n.cache,
                      value: formatBytes(stats.totalBytes),
                      icon: TablerIcons.database,
                    ),
                    FreadSettingRow(
                      label: l10n.storageArticles,
                      value:
                          '${stats.offlineArticleCount} · ${formatBytes(stats.articlesBytes)}',
                      icon: TablerIcons.fileText,
                    ),
                    FreadSettingRow(
                      label: l10n.storageImages,
                      value: formatBytes(stats.imagesBytes),
                      icon: TablerIcons.photo,
                    ),
                    FreadSettingRow(
                      label: l10n.storageCorpus,
                      value:
                          '${stats.corpusFiles} · ${formatBytes(stats.corpusBytes)}',
                      icon: TablerIcons.world,
                    ),
                    FreadSettingRow(
                      label: l10n.storageFeed,
                      value: formatBytes(stats.feedSnapshotBytes),
                      icon: TablerIcons.home,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                FreadSectionHeader(
                  title: l10n.cacheBudget,
                  trailing: Text(
                    '${formatBytes(stats.totalBytes)} / ${settings.cacheBudgetMb} MB',
                    style: AppTypography.monoSmall.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  child: LinearProgressIndicator(
                    value: usageRatio,
                    minHeight: 6,
                    backgroundColor: AppColors.border,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Slider(
                  value: settings.cacheBudgetMb.toDouble().clamp(100, 1000),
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
                const SizedBox(height: AppSpacing.md),
                FreadGroup(
                  title: l10n.cache,
                  children: [
                    FreadSettingRow(
                      label: l10n.clearCorpus,
                      icon: TablerIcons.world,
                      value:
                          '${stats.corpusFiles} · ${formatBytes(stats.corpusBytes)}',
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
                      label: l10n.deleteAllOffline,
                      icon: TablerIcons.trash,
                      destructive: true,
                      value:
                          '${stats.offlineArticleCount} · ${formatBytes(stats.offlineBytes)}',
                      onTap: _busy || stats.offlineArticleCount == 0
                          ? null
                          : () => _deleteAll(stats),
                    ),
                    FreadSettingRow(
                      label: l10n.clearFeed,
                      icon: TablerIcons.refresh,
                      value: formatBytes(stats.feedSnapshotBytes),
                      onTap: _busy ? null : () => _clearFeed(stats),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                FreadBanner(
                  icon: TablerIcons.heart,
                  message: l10n.storageFavoritesSafeNote,
                ),
                const SizedBox(height: AppSpacing.lg),
                if (library.offline.isNotEmpty)
                  FreadGroup(
                    title: '${library.offlineCount} ${l10n.offline}',
                    children: [
                      for (final item in library.offline)
                        _OfflineRow(
                          item: item,
                          busy: _busy && library.busySlug == item.slug,
                          onDelete: () => _run(
                            () => context
                                .read<LibraryCubit>()
                                .removeOffline(item.slug),
                          ),
                        ),
                    ],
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

class _OfflineRow extends StatelessWidget {
  const _OfflineRow({
    required this.item,
    required this.busy,
    required this.onDelete,
  });

  final OfflineArticleEntity item;
  final bool busy;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return FreadSettingRow(
      label: item.title,
      icon: TablerIcons.fileText,
      value: formatBytes(item.sizeBytes),
      trailing: busy
          ? const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : IconButton(
              tooltip: context.l10n.delete,
              onPressed: onDelete,
              icon: const Icon(TablerIcons.trash, size: 17),
            ),
    );
  }
}
