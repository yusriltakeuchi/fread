import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/feed_cubit.dart';
import 'package:fread/application/cubits/library_cubit.dart';
import 'package:fread/application/cubits/mirror_cubit.dart';
import 'package:fread/application/cubits/unlock_cubit.dart';
import 'package:fread/application/states/app_states.dart';
import 'package:fread/application/states/feed_states.dart';
import 'package:fread/application/states/library_states.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/networks/error_handler.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/mirror/mirror_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/presentation/widgets/fread_article_card.dart';
import 'package:fread/presentation/widgets/fread_badge.dart';
import 'package:fread/presentation/widgets/fread_brand.dart';
import 'package:fread/presentation/widgets/fread_controls.dart';
import 'package:fread/presentation/widgets/fread_overlays.dart';
import 'package:fread/presentation/widgets/fread_states.dart';
import 'package:fread/routing/router.dart';
import 'package:fread/routing/route_args.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

@RoutePage()
class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen>
    with AutomaticKeepAliveClientMixin {
  final _urlController = TextEditingController();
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
    _urlController.dispose();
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

  Future<void> _paste() async {
    final cubit = context.read<UnlockCubit>();
    final data = await Clipboard.getData('text/plain');
    final text = data?.text?.trim();
    if (text == null || text.isEmpty) return;
    _urlController.text = text;
    cubit.clearError();
  }

  void _openInput() {
    final unlock = context.read<UnlockCubit>();
    final target = unlock.validate(_urlController.text);
    if (target == null) return;
    context.router.push(ArticleRoute(args: ArticlePageArgs(target: target)));
  }

  Future<void> _showCardSheet(ArticleCardEntity card) async {
    final library = context.read<LibraryCubit>();
    final favorite = library.state.when(
      initial: (data) => data.isFavorite(card.slug),
      loading: (data) => data.isFavorite(card.slug),
      loaded: (data) => data.isFavorite(card.slug),
      empty: (data) => data.isFavorite(card.slug),
      failure: (_, data) => data.isFavorite(card.slug),
    );
    final l10n = context.l10n;
    await showFreadSheet<void>(
      context,
      title: card.title,
      children: [
        FreadSheetAction(
          icon: favorite ? TablerIcons.heartFilled : TablerIcons.heart,
          label: favorite ? l10n.unfavorite : l10n.favorite,
          onTap: () {
            Navigator.of(context).pop();
            library.toggleFavorite(card);
          },
        ),
        FreadSheetAction(
          icon: TablerIcons.download,
          label: l10n.download,
          onTap: () {
            Navigator.of(context).pop();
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
          },
        ),
        FreadSheetAction(
          icon: TablerIcons.share,
          label: l10n.share,
          onTap: () {
            Navigator.of(context).pop();
            showFreadSnackBar(context, card.url);
          },
        ),
        FreadSheetAction(
          icon: TablerIcons.externalLink,
          label: l10n.openOriginal,
          onTap: () {
            Navigator.of(context).pop();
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
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = context.l10n;
    return ScaffoldMessenger(
      child: Scaffold(
        body: SafeArea(
          child: BlocConsumer<FeedCubit, FeedState>(
            listenWhen: (previous, current) => previous != current,
            listener: (context, state) {
              state.maybeWhen(
                failure: (failure, _) =>
                    showFreadSnackBar(context, failure.displayMessage),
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
                    SliverToBoxAdapter(child: _unlockCard()),
                    SliverToBoxAdapter(child: _filters(data)),
                    if (data.usingCache || data.isStale)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.screenHorizontal,
                            0,
                            AppSpacing.screenHorizontal,
                            AppSpacing.sm,
                          ),
                          child: FreadBanner(
                            message: l10n.offlineMode,
                            icon: TablerIcons.world,
                            actionLabel: l10n.retry,
                            onAction: () =>
                                context.read<FeedCubit>().load(refresh: true),
                          ),
                        ),
                      ),
                    ..._body(data, failure, hardFailure, isLoading),
                    const SliverToBoxAdapter(
                      child: SizedBox(height: AppSpacing.xxl),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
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
            message: failure?.displayMessage ?? l10n.errorNetwork,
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
            title: l10n.noArticles,
            body: l10n.noArticlesBody,
            icon: TablerIcons.inbox,
            actionLabel: l10n.retry,
            onAction: () => context.read<FeedCubit>().refresh(),
          ),
        ),
      ];
    }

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
            return BlocBuilder<LibraryCubit, LibraryState>(
              buildWhen: (previous, current) => previous != current,
              builder: (context, library) {
                final libraryData = library.when(
                  initial: (data) => data,
                  loading: (data) => data,
                  loaded: (data) => data,
                  empty: (data) => data,
                  failure: (_, data) => data,
                );
                return FreadArticleCard(
                  card: card,
                  isFavorite: libraryData.isFavorite(card.slug),
                  hasOffline: libraryData.offline.any(
                    (item) => item.slug == card.slug,
                  ),
                  onTap: () => context.router.push(
                    ArticleRoute(
                      args: ArticlePageArgs(
                        target: card.url,
                        card: card,
                        source: card.source,
                      ),
                    ),
                  ),
                  onLongPress: () => _showCardSheet(card),
                );
              },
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
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        AppSpacing.md,
        AppSpacing.screenHorizontal,
        AppSpacing.md,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const FreadWordmark(size: 26),
          const SizedBox(width: AppSpacing.md),
          if (data.unlockedCount != null)
            FreadBadge(
              label:
                  '${formatCount(data.unlockedCount)} ${context.l10n.unlocked}',
              tone: FreadBadgeTone.primary,
            ),
          const Spacer(),
          BlocBuilder<MirrorCubit, MirrorState>(
            builder: (context, mirror) {
              final mirrorData = mirror.when(
                initial: (data) => data,
                loading: (data) => data,
                ready: (data) => data,
                failure: (_, data) => data,
              );
              final source = _preferredSource(mirrorData.preferredId);
              return FreadStatusDot(
                label: source?.name ?? context.l10n.auto,
                color:
                    mirrorData.healthFor(source?.id ?? '')?.status ==
                        MirrorStatus.healthy
                    ? AppColors.success
                    : AppColors.textTertiary,
              );
            },
          ),
        ],
      ),
    );
  }

  MirrorSourceEntity? _preferredSource(String? id) {
    if (id == null) return null;
    for (final source in Endpoint.mirrorCatalog) {
      if (source.id == id) return source;
    }
    return null;
  }

  Widget _unlockCard() {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        0,
        AppSpacing.screenHorizontal,
        AppSpacing.md,
      ),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: AppColors.border),
        ),
        child: BlocBuilder<UnlockCubit, UnlockState>(
          builder: (context, unlock) {
            final error = unlock.maybeWhen(
              error: (message) => message,
              orElse: () => null,
            );
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      TablerIcons.lock,
                      size: 16,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(l10n.unlockTitle, style: AppTypography.label),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                FreadTextField(
                  controller: _urlController,
                  hintText: l10n.unlockHint,
                  errorText: error,
                  prefixIcon: TablerIcons.link,
                  keyboardType: TextInputType.url,
                  onSubmitted: (_) => _openInput(),
                  suffix: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: l10n.paste,
                        onPressed: _paste,
                        icon: const Icon(TablerIcons.clipboard, size: 17),
                      ),
                      IconButton(
                        tooltip: l10n.clear,
                        onPressed: () {
                          _urlController.clear();
                          context.read<UnlockCubit>().clearError();
                        },
                        icon: const Icon(TablerIcons.x, size: 17),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Align(
                  alignment: Alignment.centerRight,
                  child: FreadButton(
                    label: l10n.open,
                    onPressed: _openInput,
                    icon: TablerIcons.arrowRight,
                  ),
                ),
              ],
            );
          },
        ),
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
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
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
