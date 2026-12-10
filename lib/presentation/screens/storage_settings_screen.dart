import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/app_settings_cubit.dart';
import 'package:fread/application/cubits/library_cubit.dart';
import 'package:fread/application/states/app_states.dart';
import 'package:fread/application/states/library_states.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/core/storage/article_file_store.dart';
import 'package:fread/core/storage/corpus_cache_store.dart';
import 'package:fread/domain/entities/library/library_entities.dart';
import 'package:fread/injection/injector.dart';
import 'package:fread/presentation/widgets/fread_badge.dart';
import 'package:fread/presentation/widgets/fread_controls.dart';
import 'package:fread/presentation/widgets/fread_overlays.dart';
import 'package:fread/presentation/widgets/fread_states.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

@RoutePage()
class StorageSettingsScreen extends StatefulWidget {
  const StorageSettingsScreen({super.key});

  @override
  State<StorageSettingsScreen> createState() => _StorageSettingsScreenState();
}

class _StorageSettingsScreenState extends State<StorageSettingsScreen> {
  static const _budgets = [100, 250, 500, 1000];
  ({int files, int bytes})? _corpus;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LibraryCubit>().load();
      _loadCorpus();
    });
  }

  Future<void> _loadCorpus() async {
    final stats = await getIt<CorpusCacheStore>().stats();
    if (!mounted) return;
    setState(() => _corpus = stats);
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _deleteAll(LibraryData data) async {
    final l10n = context.l10n;
    final confirmed = await showFreadConfirm(
      context,
      title: l10n.deleteAllOffline,
      message: l10n.noOfflineBody,
      confirmLabel: l10n.clear,
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    await _run(() async {
      final cubit = context.read<LibraryCubit>();
      for (final item in data.offline) {
        await cubit.removeOffline(item.slug);
      }
    });
  }

  Future<void> _deleteNonFavorites(LibraryData data) async {
    final l10n = context.l10n;
    final confirmed = await showFreadConfirm(
      context,
      title: l10n.deleteNonFavorite,
      message: l10n.noOfflineBody,
      confirmLabel: l10n.clear,
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    final favorites = data.favorites.map((item) => item.card.slug).toSet();
    await _run(() async {
      final cubit = context.read<LibraryCubit>();
      for (final item in data.offline) {
        if (!favorites.contains(item.slug)) {
          await cubit.removeOffline(item.slug);
        }
      }
    });
  }

  Future<void> _clearCorpus() async {
    await _run(() async {
      await getIt<CorpusCacheStore>().clear();
      await _loadCorpus();
      if (!mounted) return;
      showFreadSnackBar(context, context.l10n.deleted);
    });
  }

  Future<void> _clearFeed() async {
    await _run(() async {
      await getIt<ArticleFileStore>().clearFeedSnapshot();
      if (!mounted) return;
      showFreadSnackBar(context, context.l10n.deleted);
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
    final library = context.watch<LibraryCubit>().state.when(
      initial: (data) => data,
      loading: (data) => data,
      loaded: (data) => data,
      empty: (data) => data,
      failure: (_, data) => data,
    );
    final totalBytes = library.offline.fold<int>(
      0,
      (sum, item) => sum + item.sizeBytes,
    );
    final corpus = _corpus;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: context.l10n.back,
          onPressed: () => context.router.maybePop(),
          icon: const Icon(TablerIcons.arrowLeft),
        ),
        title: Text(l10n.settingsStorage),
      ),
      body: ListView(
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
                child: Text(l10n.offline, style: AppTypography.headline),
              ),
              FreadBadge(
                label: formatBytes(totalBytes),
                tone: FreadBadgeTone.primary,
                icon: TablerIcons.database,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          if (library.offline.isEmpty)
            FreadEmptyState(
              title: l10n.noOffline,
              body: l10n.noOfflineBody,
              icon: TablerIcons.download,
            )
          else
            FreadGroup(
              title: '${library.offlineCount} ${l10n.offline}',
              children: [
                for (final item in library.offline)
                  _OfflineRow(
                    item: item,
                    busy: _busy && library.busySlug == item.slug,
                    onDelete: () => _run(
                      () =>
                          context.read<LibraryCubit>().removeOffline(item.slug),
                    ),
                  ),
              ],
            ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: FreadButton(
                  label: l10n.deleteAllOffline,
                  onPressed: library.offline.isEmpty || _busy
                      ? null
                      : () => _deleteAll(library),
                  variant: FreadButtonVariant.danger,
                  icon: TablerIcons.trash,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: FreadButton(
                  label: l10n.deleteNonFavorite,
                  onPressed: library.offline.isEmpty || _busy
                      ? null
                      : () => _deleteNonFavorites(library),
                  variant: FreadButtonVariant.secondary,
                  icon: TablerIcons.filter,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          FreadSectionHeader(title: l10n.cacheBudget),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final budget in _budgets)
                FreadChipButton(
                  label: '$budget MB',
                  selected: settings.cacheBudgetMb == budget,
                  onTap: () =>
                      context.read<AppSettingsCubit>().setCacheBudget(budget),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          FreadGroup(
            title: l10n.cache,
            children: [
              FreadSettingRow(
                label: l10n.clearCorpus,
                icon: TablerIcons.world,
                value: corpus == null
                    ? null
                    : '${corpus.files} · ${formatBytes(corpus.bytes)}',
                onTap: _busy ? null : _clearCorpus,
              ),
              FreadSettingRow(
                label: l10n.clearFeed,
                icon: TablerIcons.refresh,
                onTap: _busy ? null : _clearFeed,
              ),
            ],
          ),
          if (_busy) ...[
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
              tooltip: context.l10n.clear,
              onPressed: onDelete,
              icon: const Icon(TablerIcons.trash, size: 17),
            ),
    );
  }
}
