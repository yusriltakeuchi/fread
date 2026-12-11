import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/library/library_cubit.dart';
import 'package:fread/application/states/library/library_states.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/extensions/state_ext.dart';
import 'package:fread/core/networks/failure.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/core/utils/date_utils.dart';
import 'package:fread/domain/entities/library/library_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/gen/assets.gen.dart';
import 'package:fread/presentation/widgets/article/article_card_actions_sheet.dart';
import 'package:fread/presentation/widgets/article/fread_article_card.dart';
import 'package:fread/presentation/widgets/common/fread_badge.dart';
import 'package:fread/presentation/widgets/common/fread_controls.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:fread/presentation/widgets/feedback/fread_states.dart';
import 'package:fread/routing/route_args.dart';
import 'package:fread/routing/router.dart';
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
          bottom: false,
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
              final data = libraryState.current;
              return RefreshIndicator(
                onRefresh: () => context.read<LibraryCubit>().load(),
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.screenHorizontalW,
                    AppSpacing.mdH,
                    AppSpacing.screenHorizontalW,
                    AppSetting.setHeight(96),
                  ),
                  children: [
                    Text(
                      l10n.library,
                      style: AppTypography.display.copyWith(
                        fontSize: AppSetting.setFontSize(26),
                      ),
                    ),
                    Space.h(3),
                    Text(
                      '${data.favoriteCount} ${l10n.favorites} · '
                      '${data.offlineCount} ${l10n.offline} · '
                      '${data.historyCount} ${l10n.history}',
                      style: AppTypography.monoSmall,
                    ),
                    Space.h(AppSpacing.md),
                    FreadSegmentedControl<LibraryTab>(
                      values: LibraryTab.values,
                      labels: [l10n.favorites, l10n.offline, l10n.history],
                      selected: data.tab,
                      onChanged: (tab) =>
                          context.read<LibraryCubit>().setTab(tab),
                    ),
                    Space.h(AppSpacing.md),
                    if (failure != null &&
                        data.favorites.isEmpty &&
                        data.offline.isEmpty &&
                        data.history.isEmpty)
                      FreadErrorState(
                        message: context.failureMessage(failure),
                        onRetry: () => context.read<LibraryCubit>().load(),
                      )
                    else ...[
                      if (data.tab == LibraryTab.favorites &&
                          data.favorites.isNotEmpty)
                        _sortRow(data),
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
      padding: EdgeInsets.only(bottom: AppSpacing.smH),
      child: Row(
        children: [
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
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSetting.setWidth(10),
                vertical: AppSetting.setHeight(6),
              ),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: AppRadius.pillRadius,
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    TablerIcons.sortAscending,
                    size: AppSetting.setWidth(14),
                    color: AppColors.textTertiary,
                  ),
                  Space.w(6),
                  Text(
                    l10n.sortOrderLabel(data.sortOrder),
                    style: AppTypography.monoSmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Space.w(4),
                  Icon(
                    TablerIcons.chevronDown,
                    size: AppSetting.setWidth(14),
                    color: AppColors.textTertiary,
                  ),
                ],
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
          illustration: Assets.illustrations.emptyFavorites,
        ),
      ];
    }
    return [
      for (final favorite in data.sortedFavorites)
        Padding(
          padding: EdgeInsets.only(bottom: AppSpacing.smH),
          child: Dismissible(
            key: ValueKey('fav-${favorite.card.slug}'),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: EdgeInsets.only(right: AppSpacing.lgW),
              decoration: BoxDecoration(
                color: AppColors.errorContainer,
                borderRadius: AppRadius.largeRadius,
              ),
              child: Icon(
                TablerIcons.trash,
                size: AppSetting.setWidth(20),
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
              onLongPress: () => showArticleCardActionsSheet(
                context,
                card: favorite.card,
                hasOffline: favorite.hasOffline,
                onRemoveFavorite: () => _removeFavoriteWithUndo(favorite),
              ),
            ),
          ),
        ),
    ];
  }

  List<Widget> _offline(LibraryData data) {
    final l10n = context.l10n;
    if (data.offline.isEmpty) {
      return [
        FreadEmptyState(
          title: l10n.noOffline,
          body: l10n.noOfflineBody,
          illustration: Assets.illustrations.emptyOffline,
        ),
      ];
    }
    final totalBytes = data.offline.fold<int>(
      0,
      (sum, item) => sum + item.sizeBytes,
    );
    return [
      Padding(
        padding: EdgeInsets.only(bottom: AppSpacing.smH),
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
          padding: EdgeInsets.only(bottom: AppSpacing.xsH),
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
          illustration: Assets.illustrations.emptyHistory,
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
        padding: EdgeInsets.only(bottom: AppSpacing.smH),
        child: Row(
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final (filter, label) in filters) ...[
                      FreadChipButton(
                        label: label,
                        selected: data.historyFilter == filter,
                        onTap: () => context
                            .read<LibraryCubit>()
                            .setHistoryFilter(filter),
                      ),
                      Space.w(AppSpacing.xs),
                    ],
                  ],
                ),
              ),
            ),
            TextButton(
              onPressed: () => _confirmClearHistory(data.history.length),
              child: Text(l10n.clear),
            ),
          ],
        ),
      ),
      if (filtered.isEmpty)
        FreadEmptyState(
          title: l10n.noHistory,
          body: l10n.noHistoryBody,
          illustration: Assets.illustrations.emptyHistory,
        )
      else
        for (final entry in filtered)
          Padding(
            padding: EdgeInsets.only(bottom: AppSpacing.xsH),
            child: _HistoryRow(
              entry: entry,
              onTap: () => context.router.push(
                ArticleRoute(
                  args: ArticlePageArgs(
                    target: entry.url,
                    source: entry.source,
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
    final spinnerSize = AppSetting.setWidth(16);
    return Material(
      color: AppColors.surface,
      borderRadius: AppRadius.largeRadius,
      child: InkWell(
        onTap: onOpen,
        borderRadius: AppRadius.largeRadius,
        child: Container(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.mdW,
            AppSpacing.smH,
            AppSpacing.xsW,
            AppSpacing.smH,
          ),
          decoration: BoxDecoration(
            borderRadius: AppRadius.largeRadius,
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Icon(
                TablerIcons.download,
                size: AppSetting.setWidth(18),
                color: AppColors.success,
              ),
              Space.w(AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.title.copyWith(
                        fontSize: AppSetting.setFontSize(15),
                      ),
                    ),
                    Space.h(4),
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
                Padding(
                  padding: EdgeInsets.all(AppSpacing.smW),
                  child: SizedBox(
                    width: spinnerSize,
                    height: spinnerSize,
                    child: const CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              else ...[
                IconButton(
                  tooltip: l10n.updateCopy,
                  onPressed: onUpdate,
                  icon: Icon(
                    TablerIcons.refresh,
                    size: AppSetting.setWidth(17),
                  ),
                ),
                IconButton(
                  tooltip: l10n.delete,
                  onPressed: onDelete,
                  icon: Icon(TablerIcons.trash, size: AppSetting.setWidth(17)),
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
      borderRadius: AppRadius.largeRadius,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.largeRadius,
        child: Container(
          padding: EdgeInsets.all(AppSpacing.mdW),
          decoration: BoxDecoration(
            borderRadius: AppRadius.largeRadius,
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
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
              Space.h(6),
              Text(
                entry.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.title.copyWith(
                  fontSize: AppSetting.setFontSize(15),
                ),
              ),
              Space.h(8),
              ClipRRect(
                borderRadius: AppRadius.pillRadius,
                child: LinearProgressIndicator(
                  value: entry.progress.clamp(0.0, 1.0),
                  minHeight: AppSetting.setHeight(2),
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
