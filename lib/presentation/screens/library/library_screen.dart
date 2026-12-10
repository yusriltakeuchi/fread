import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/library/library_cubit.dart';
import 'package:fread/application/states/library/library_states.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/networks/failure.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/core/utils/date_utils.dart';
import 'package:fread/domain/entities/library/library_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/presentation/widgets/article/fread_article_card.dart';
import 'package:fread/presentation/widgets/common/fread_badge.dart';
import 'package:fread/presentation/widgets/common/fread_controls.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:fread/presentation/widgets/feedback/fread_states.dart';
import 'package:fread/routing/route_args.dart';
import 'package:fread/routing/router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

@RoutePage()
class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LibraryCubit>().load();
    });
  }

  Future<void> _removeFavoriteWithUndo(FavoriteEntity favorite) async {
    final l10n = context.l10n;
    final cubit = context.read<LibraryCubit>();
    var deleteOffline = false;
    if (favorite.hasOffline) {
      deleteOffline = await showFreadConfirm(
        context,
        title: l10n.deleteOfflineTooTitle,
        message: l10n.deleteOfflineTooBody,
        confirmLabel: l10n.delete,
        destructive: true,
      );
      if (!mounted) return;
    }
    await cubit.removeFavorite(
      favorite.card,
      alsoDeleteOffline: deleteOffline,
    );
    if (!mounted) return;
    showFreadSnackBar(
      context,
      l10n.removed,
      duration: const Duration(seconds: 5),
      actionLabel: l10n.undo,
      onAction: () => cubit.toggleFavorite(favorite.card),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = context.l10n;
    return ScaffoldMessenger(
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<LibraryCubit, LibraryState>(
            builder: (context, libraryState) {
              final isLoading = libraryState.maybeWhen(
                loading: (_) => true,
                orElse: () => false,
              );
              final failure = libraryState.maybeWhen(
                failure: (f, _) => f,
                orElse: () => null as Failure?,
              );
              final data = libraryState.when(
                initial: (data) => data,
                loading: (data) => data,
                loaded: (data) => data,
                empty: (data) => data,
                failure: (_, data) => data,
              );
              return RefreshIndicator(
                onRefresh: () => context.read<LibraryCubit>().load(),
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenHorizontal,
                    AppSpacing.md,
                    AppSpacing.screenHorizontal,
                    AppSpacing.xxl,
                  ),
                  children: [
                    Text(
                      l10n.library,
                      style: AppTypography.display.copyWith(fontSize: 26),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      '${data.favoriteCount} ${l10n.favorites} · '
                      '${data.offlineCount} ${l10n.offline} · '
                      '${data.historyCount} ${l10n.history}',
                      style: AppTypography.monoSmall,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    FreadSegmentedControl<LibraryTab>(
                      values: LibraryTab.values,
                      labels: [l10n.favorites, l10n.offline, l10n.history],
                      selected: data.tab,
                      onChanged: (tab) =>
                          context.read<LibraryCubit>().setTab(tab),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    if (failure != null &&
                        data.favorites.isEmpty &&
                        data.offline.isEmpty &&
                        data.history.isEmpty)
                      FreadErrorState(
                        message: context.failureMessage(failure),
                        onRetry: () => context.read<LibraryCubit>().load(),
                      )
                    else ...[
                      if (data.tab == LibraryTab.favorites) _sortRow(data),
                      if (isLoading &&
                          data.favorites.isEmpty &&
                          data.offline.isEmpty)
                        const FreadLoadingState(count: 3)
                      else
                        ..._body(data),
                    ],
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _sortRow(LibraryData data) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          const Icon(
            TablerIcons.sortAscending,
            size: 15,
            color: AppColors.textTertiary,
          ),
          const SizedBox(width: AppSpacing.xs),
          PopupMenuButton<SortOrder>(
            initialValue: data.sortOrder,
            onSelected: (order) =>
                context.read<LibraryCubit>().setSortOrder(order),
            itemBuilder: (context) => [
              for (final order in SortOrder.values)
                PopupMenuItem(
                  value: order,
                  child: Text(l10n.sortOrderLabel(order)),
                ),
            ],
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                l10n.sortOrderLabel(data.sortOrder),
                style: AppTypography.monoSmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ),
          const Spacer(),
          Text(
            '${data.sortedFavorites.length}',
            style: AppTypography.monoSmall,
          ),
        ],
      ),
    );
  }

  List<Widget> _body(LibraryData data) {
    return switch (data.tab) {
      LibraryTab.favorites => _favorites(data),
      LibraryTab.offline => _offline(data),
      LibraryTab.history => _history(data),
    };
  }

  List<Widget> _favorites(LibraryData data) {
    final l10n = context.l10n;
    if (data.favorites.isEmpty) {
      return [
        FreadEmptyState(
          title: l10n.noFavorites,
          body: l10n.noFavoritesBody,
          icon: TablerIcons.heart,
        ),
      ];
    }
    return [
      for (final favorite in data.sortedFavorites)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: Dismissible(
            key: ValueKey('fav-${favorite.card.slug}'),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.errorContainer,
                borderRadius: BorderRadius.circular(AppRadius.xl),
              ),
              child: const Icon(
                TablerIcons.trash,
                color: AppColors.textPrimary,
              ),
            ),
            confirmDismiss: (_) async {
              await _removeFavoriteWithUndo(favorite);
              return false;
            },
            child: FreadArticleCard(
              card: favorite.card,
              isFavorite: true,
              hasOffline: favorite.hasOffline,
              onTap: () {
                final card = favorite.card;
                context.router.push(
                  ArticleRoute(
                    args: ArticlePageArgs(
                      target: card.url,
                      card: card,
                      source: card.source,
                    ),
                  ),
                );
              },
              onLongPress: () => _favoriteSheet(favorite),
            ),
          ),
        ),
    ];
  }

  Future<void> _favoriteSheet(FavoriteEntity favorite) async {
    final l10n = context.l10n;
    final cubit = context.read<LibraryCubit>();
    final card = favorite.card;
    final url = card.originalUrl?.isNotEmpty == true
        ? card.originalUrl!
        : card.url;

    await showFreadSheet<void>(
      context,
      title: card.title,
      children: [
        FreadSheetAction(
          icon: favorite.hasOffline ? TablerIcons.trash : TablerIcons.download,
          label: favorite.hasOffline ? l10n.removeOffline : l10n.download,
          onTap: () {
            Navigator.of(context).pop();
            if (favorite.hasOffline) {
              cubit.removeOffline(card.slug);
            } else {
              context.router.push(
                ArticleRoute(
                  args: ArticlePageArgs(
                    target: card.url,
                    card: card,
                    source: card.source,
                    autoDownload: true,
                  ),
                ),
              );
            }
          },
        ),
        FreadSheetAction(
          icon: TablerIcons.share3,
          label: l10n.share,
          onTap: () {
            Navigator.of(context).pop();
            SharePlus.instance.share(
              ShareParams(text: url, subject: card.title),
            );
          },
        ),
        FreadSheetAction(
          icon: TablerIcons.heartFilled,
          label: l10n.unfavorite,
          destructive: true,
          onTap: () {
            Navigator.of(context).pop();
            _removeFavoriteWithUndo(favorite);
          },
        ),
      ],
    );
  }

  List<Widget> _offline(LibraryData data) {
    final l10n = context.l10n;
    if (data.offline.isEmpty) {
      return [
        FreadEmptyState(
          title: l10n.noOffline,
          body: l10n.noOfflineBody,
          icon: TablerIcons.download,
        ),
      ];
    }
    final totalBytes = data.offline.fold<int>(
      0,
      (sum, item) => sum + item.sizeBytes,
    );
    return [
      Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: Row(
          children: [
            FreadBadge(
              label: formatBytes(totalBytes),
              tone: FreadBadgeTone.neutral,
              icon: TablerIcons.database,
            ),
            const Spacer(),
            TextButton(
              onPressed: () => _confirmDeleteAll(data.offline, totalBytes),
              child: Text(l10n.deleteAllOffline),
            ),
          ],
        ),
      ),
      for (final item in data.offline)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.xs),
          child: _OfflineRow(
            item: item,
            busy: data.busySlug == item.slug,
            onOpen: () => context.router.push(
              ArticleRoute(
                args: ArticlePageArgs(
                  target: item.canonicalUrl,
                  offlineOnly: true,
                  source: ArticleSource.unknown,
                ),
              ),
            ),
            onUpdate: () => context.router.push(
              ArticleRoute(
                args: ArticlePageArgs(
                  target: item.canonicalUrl,
                  offlineOnly: false,
                  autoDownload: true,
                ),
              ),
            ),
            onDelete: () =>
                context.read<LibraryCubit>().removeOffline(item.slug),
          ),
        ),
    ];
  }

  Future<void> _confirmDeleteAll(
    List<OfflineArticleEntity> items,
    int totalBytes,
  ) async {
    final l10n = context.l10n;
    final confirmed = await showFreadConfirm(
      context,
      title: l10n.deleteAllOffline,
      message: '${items.length} ${l10n.offline} (${formatBytes(totalBytes)})',
      confirmLabel: l10n.delete,
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    await context.read<LibraryCubit>().deleteAllOffline();
  }

  List<Widget> _history(LibraryData data) {
    final l10n = context.l10n;
    if (data.history.isEmpty) {
      return [
        FreadEmptyState(
          title: l10n.noHistory,
          body: l10n.noHistoryBody,
          icon: TablerIcons.history,
        ),
      ];
    }
    final filtered = data.filteredHistory;
    final filters = [
      (HistoryFilter.all, l10n.all),
      (HistoryFilter.week, l10n.thisWeek),
      (HistoryFilter.month, l10n.thisMonth),
    ];

    return [
      Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: Row(
          children: [
            Expanded(
              child: Wrap(
                spacing: AppSpacing.xs,
                children: [
                  for (final (filter, label) in filters)
                    FreadChipButton(
                      label: label,
                      selected: data.historyFilter == filter,
                      onTap: () =>
                          context.read<LibraryCubit>().setHistoryFilter(filter),
                    ),
                ],
              ),
            ),
            TextButton(
              onPressed: () => _confirmClearHistory(data.history.length),
              child: Text(l10n.clearHistory),
            ),
          ],
        ),
      ),
      if (filtered.isEmpty)
        FreadEmptyState(
          title: l10n.noHistory,
          body: l10n.noHistoryBody,
          icon: TablerIcons.history,
        )
      else
        for (final entry in filtered)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xs),
            child: _HistoryRow(
              entry: entry,
              onTap: () => context.router.push(
                ArticleRoute(
                  args: ArticlePageArgs(
                    target: entry.url,
                    source: entry.source,
                    // Spec (`FEATURES.md §8`): resume only in 5–95% range.
                    resumeProgress:
                        entry.progress >= 0.05 && entry.progress <= 0.95
                        ? entry.progress
                        : null,
                  ),
                ),
              ),
            ),
          ),
    ];
  }

  Future<void> _confirmClearHistory(int count) async {
    final l10n = context.l10n;
    final confirmed = await showFreadConfirm(
      context,
      title: l10n.clearHistory,
      message: '${l10n.clearHistoryConfirm} ($count)',
      confirmLabel: l10n.clear,
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    await context.read<LibraryCubit>().clearHistory();
  }
}

class _OfflineRow extends StatelessWidget {
  const _OfflineRow({
    required this.item,
    required this.busy,
    required this.onOpen,
    required this.onUpdate,
    required this.onDelete,
  });

  final OfflineArticleEntity item;
  final bool busy;
  final VoidCallback onOpen;
  final VoidCallback onUpdate;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        onTap: onOpen,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              const Icon(
                TablerIcons.download,
                size: 18,
                color: AppColors.success,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.title.copyWith(fontSize: 14.5),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${formatBytes(item.sizeBytes)} · '
                      '${DateUtilsFread.formatDate(item.savedAt, locale: l10n.localeName)} · '
                      '${item.mirrorId}',
                      style: AppTypography.monoSmall,
                    ),
                  ],
                ),
              ),
              if (busy)
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              else ...[
                IconButton(
                  tooltip: l10n.updateCopy,
                  onPressed: onUpdate,
                  icon: const Icon(TablerIcons.refresh, size: 17),
                ),
                IconButton(
                  tooltip: l10n.delete,
                  onPressed: onDelete,
                  icon: const Icon(TablerIcons.trash, size: 17),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow({required this.entry, required this.onTap});

  final HistoryEntryEntity entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    TablerIcons.clock,
                    size: 14,
                    color: AppColors.textTertiary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    DateUtilsFread.relative(
                      entry.readAt,
                      locale: context.l10n.localeName,
                    ),
                    style: AppTypography.monoSmall,
                  ),
                  const Spacer(),
                  Text(
                    '${(entry.progress * 100).round()}%',
                    style: AppTypography.monoSmall,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                entry.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.title.copyWith(fontSize: 14.5),
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.pill),
                child: LinearProgressIndicator(
                  value: entry.progress.clamp(0.0, 1.0),
                  minHeight: 2,
                  backgroundColor: AppColors.border,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
