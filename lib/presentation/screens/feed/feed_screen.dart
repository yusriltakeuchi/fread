import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/feed/feed_cubit.dart';
import 'package:fread/application/cubits/library/library_cubit.dart';
import 'package:fread/application/cubits/mirror/mirror_cubit.dart';
import 'package:fread/application/states/feed/feed_states.dart';
import 'package:fread/application/states/library/library_states.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/constant/mirror_catalog.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/extensions/state_ext.dart';
import 'package:fread/core/networks/failure.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/presentation/widgets/article/article_card_actions_sheet.dart';
import 'package:fread/presentation/widgets/article/fread_article_card.dart';
import 'package:fread/presentation/widgets/common/fread_brand.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:fread/presentation/widgets/feedback/fread_states.dart';
import 'package:fread/routing/route_args.dart';
import 'package:fread/routing/router.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

@RoutePage()
class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen>
    with AutomaticKeepAliveClientMixin {
  final _scrollController = ScrollController();

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final feedState = context.read<FeedCubit>().state;
      if (feedState.maybeWhen(initial: () => true, orElse: () => false)) {
        context.read<FeedCubit>().load();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 400) {
      context.read<FeedCubit>().loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = context.l10n;
    return ScaffoldMessenger(
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: BlocConsumer<FeedCubit, FeedState>(
            listenWhen: (previous, current) => previous != current,
            listener: (context, state) {
              state.maybeWhen(
                failure: (failure, _) =>
                    showFreadSnackBar(context, context.failureMessage(failure)),
                orElse: () {},
              );
            },
            builder: (context, state) {
              final isLoading = state.maybeWhen(
                loading: (_) => true,
                orElse: () => false,
              );
              final (data, failure, hardFailure) = state.when(
                initial: () => (const FeedData(), null as Failure?, false),
                loading: (data) => (data, null as Failure?, false),
                loaded: (data) => (data, null as Failure?, false),
                empty: (data) => (data, null as Failure?, false),
                offline: (data, failure) => (data, failure, false),
                failure: (failure, data) => (data, failure, true),
              );
              return RefreshIndicator(
                onRefresh: () => context.read<FeedCubit>().refresh(),
                color: AppColors.primaryContainer,
                backgroundColor: AppColors.surfaceContainer,
                child: CustomScrollView(
                  controller: _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(child: _header(data)),
                    SliverToBoxAdapter(child: _filters(data)),
                    if (data.backendError != null &&
                        data.backendError!.isNotEmpty)
                      SliverToBoxAdapter(
                        child: _statusBanner(
                          message: l10n.backendError,
                          icon: TablerIcons.alertTriangle,
                        ),
                      )
                    else if (data.usingCache)
                      SliverToBoxAdapter(
                        child: _statusBanner(
                          message: l10n.offlineMode,
                          icon: TablerIcons.cloudOff,
                        ),
                      )
                    else if (data.isStale)
                      SliverToBoxAdapter(
                        child: _statusBanner(
                          message: l10n.staleSnapshot,
                          icon: TablerIcons.clock,
                        ),
                      ),
                    ..._body(data, failure, hardFailure, isLoading),
                    const SliverToBoxAdapter(child: SizedBox(height: 96)),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _statusBanner({required String message, required IconData icon}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        0,
        AppSpacing.screenHorizontal,
        AppSpacing.sm,
      ),
      child: FreadBanner(
        message: message,
        icon: icon,
        actionLabel: context.l10n.retry,
        onAction: () => context.read<FeedCubit>().load(refresh: true),
      ),
    );
  }

  List<Widget> _body(
    FeedData data,
    Failure? failure,
    bool hardFailure,
    bool isLoading,
  ) {
    final l10n = context.l10n;
    if (isLoading && data.cards.isEmpty) {
      return [const SliverToBoxAdapter(child: FreadLoadingState(count: 5))];
    }
    if (hardFailure && data.cards.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: FreadErrorState(
            message: failure == null
                ? l10n.errorNetwork
                : context.failureMessage(failure),
            onRetry: () => context.read<FeedCubit>().refresh(),
            secondaryLabel: l10n.switchMirror,
            onSecondary: () => context.router.push(const MirrorSettingsRoute()),
          ),
        ),
      ];
    }
    if (data.cards.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: FreadEmptyState(
            title: data.isFeedEmpty ? l10n.mirrorEmptyFeed : l10n.noArticles,
            body: l10n.noArticlesBody,
            icon: TablerIcons.inbox,
            actionLabel: l10n.retry,
            onAction: () => context.read<FeedCubit>().refresh(),
          ),
        ),
      ];
    }

    final libraryData = context.watch<LibraryCubit>().state.current;
    final favoriteSlugs = libraryData.favorites
        .map((e) => e.card.slug)
        .toSet();
    final offlineSlugs = libraryData.offline.map((e) => e.slug).toSet();

    return [
      SliverPadding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenHorizontal,
        ),
        sliver: SliverList.separated(
          itemCount: data.cards.length,
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
          itemBuilder: (context, index) {
            final card = data.cards[index];
            final hasOffline = offlineSlugs.contains(card.slug);
            return FreadArticleCard(
              card: card,
              isFavorite: favoriteSlugs.contains(card.slug),
              hasOffline: hasOffline,
              onTap: () => context.router.push(
                ArticleRoute(
                  args: ArticlePageArgs(
                    target: card.url,
                    card: card,
                    source: card.source,
                  ),
                ),
              ),
              onLongPress: () => showArticleCardActionsSheet(
                context,
                card: card,
                hasOffline: hasOffline,
              ),
            );
          },
        ),
      ),
      if (data.isLoadingMore)
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.md),
            child: Center(
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          ),
        ),
    ];
  }

  Widget _header(FeedData data) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        AppSpacing.md,
        AppSpacing.screenHorizontal,
        AppSpacing.sm,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const FreadWordmark(size: 26),
              if (data.unlockedCount != null) ...[
                const SizedBox(height: 3),
                Text(
                  '${formatCount(data.unlockedCount)} ${l10n.unlocked}',
                  style: AppTypography.monoSmall,
                ),
              ],
            ],
          ),
          const Spacer(),
          BlocBuilder<MirrorCubit, MirrorState>(
            builder: (context, mirror) {
              final mirrorData = mirror.current;
              final catalog = Endpoint.mirrorCatalog;
              final activeSource =
                  MirrorCatalog.byId(catalog, mirrorData.preferredId) ??
                  catalog.first;
              final status =
                  mirrorData.healthFor(activeSource.id)?.effectiveStatus() ??
                  MirrorStatus.unknown;
              final color = switch (status) {
                MirrorStatus.healthy => AppColors.success,
                MirrorStatus.degraded => AppColors.warning,
                MirrorStatus.down => AppColors.error,
                MirrorStatus.unknown => AppColors.textTertiary,
              };
              final mirrorName = mirrorData.preferredId == null
                  ? l10n.auto
                  : activeSource.name;
              return Material(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadius.pill),
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  onTap: () =>
                      context.router.push(const MirrorSettingsRoute()),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: FreadStatusDot(
                      label: '$mirrorName · ${l10n.mirrorStatusLabel(status)}',
                      color: color,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _filters(FeedData data) {
    final l10n = context.l10n;
    final filters = [
      (FeedFilter.latest, l10n.latest),
      (FeedFilter.trending, l10n.trending),
      (FeedFilter.week, l10n.thisWeek),
      (FeedFilter.long, l10n.longReads),
    ];
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xs, bottom: AppSpacing.md),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenHorizontal,
        ),
        child: Row(
          children: [
            for (final (filter, label) in filters) ...[
              FreadChipButton(
                label: label,
                count: data.filterCounts[filter],
                selected: data.filter == filter,
                onTap: () => context.read<FeedCubit>().setFilter(filter),
              ),
              const SizedBox(width: AppSpacing.xs),
            ],
          ],
        ),
      ),
    );
  }
}
