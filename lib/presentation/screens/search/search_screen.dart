import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/library/library_cubit.dart';
import 'package:fread/application/cubits/search/search_cubit.dart';
import 'package:fread/application/states/library/library_states.dart';
import 'package:fread/application/states/search/search_states.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/networks/failure.dart';
import 'package:fread/core/utils/date_utils.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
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

const List<String> _suggestionChips = ['rust', 'design', 'startup', 'ai'];

@RoutePage()
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen>
    with AutomaticKeepAliveClientMixin {
  final _controller = TextEditingController();

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _applyQuery(String query) {
    _controller.text = query;
    final cubit = context.read<SearchCubit>()..setQuery(query);
    cubit.submit();
  }

  Future<void> _submitWithGuard(SearchData data) async {
    final cubit = context.read<SearchCubit>();
    if (data.mode == SearchMode.corpus &&
        data.corpusDays == 0 &&
        data.customSince == null) {
      final confirmed = await showFreadConfirm(
        context,
        title: context.l10n.corpusAllConfirmTitle,
        message: context.l10n.corpusAllConfirmBody,
        confirmLabel: context.l10n.search,
      );
      if (!confirmed || !mounted) return;
    }
    await cubit.submit();
  }

  Future<void> _pickCustomRange() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2015),
      lastDate: now,
      initialDateRange: DateTimeRange(
        start: now.subtract(const Duration(days: 14)),
        end: now,
      ),
    );
    if (picked == null || !mounted) return;
    context.read<SearchCubit>().setCustomRange(picked.start, picked.end);
  }

  Future<void> _reloadIndex() async {
    final count = await context.read<SearchCubit>().reloadIndex();
    if (!mounted) return;
    if (count != null) {
      showFreadSnackBar(context, '$count ${context.l10n.sitemapsLabel}');
    }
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
    final url = card.originalUrl?.isNotEmpty == true
        ? card.originalUrl!
        : card.url;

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
          icon: TablerIcons.copy,
          label: l10n.copyLink,
          onTap: () {
            Navigator.of(context).pop();
            Clipboard.setData(ClipboardData(text: url));
            showFreadSnackBar(context, l10n.linkCopied);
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
          child: BlocConsumer<SearchCubit, SearchState>(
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
                running: (_) => true,
                orElse: () => false,
              );
              final (data, failure) = state.when(
                idle: (data) => (data, null as Failure?),
                running: (data) => (data, null as Failure?),
                completed: (data) => (data, null as Failure?),
                cancelled: (data) => (data, null as Failure?),
                failure: (failure, data) => (data, failure),
              );
              return CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(child: _header(data)),
                  SliverToBoxAdapter(child: _modePanel(data)),
                  if (isLoading) SliverToBoxAdapter(child: _progress(data)),
                  if (data.isPartial)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.screenHorizontal,
                          0,
                          AppSpacing.screenHorizontal,
                          AppSpacing.sm,
                        ),
                        child: FreadBanner(
                          message: l10n.partialResults,
                          actionLabel: l10n.retry,
                          onAction: () => _submitWithGuard(data),
                        ),
                      ),
                    ),
                  ..._results(data, failure, isLoading),
                  const SliverToBoxAdapter(
                    child: SizedBox(height: AppSpacing.xxl),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _header(SearchData data) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        AppSpacing.md,
        AppSpacing.screenHorizontal,
        AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.search,
            style: AppTypography.display.copyWith(fontSize: 26),
          ),
          const SizedBox(height: AppSpacing.sm),
          FreadSearchField(
            controller: _controller,
            hintText: l10n.searchHint,
            onChanged: (value) => context.read<SearchCubit>().setQuery(value),
            onSubmitted: (_) => _submitWithGuard(data),
            onClear: () => context.read<SearchCubit>().setQuery(''),
          ),
          const SizedBox(height: AppSpacing.sm),
          FreadSegmentedControl<SearchMode>(
            values: const [
              SearchMode.quick,
              SearchMode.deep,
              SearchMode.corpus,
            ],
            labels: [l10n.quick, l10n.deep, l10n.corpus],
            selected: data.mode,
            onChanged: (mode) {
              final cubit = context.read<SearchCubit>()..setMode(mode);
              if (mode == SearchMode.quick && data.query.trim().isNotEmpty) {
                cubit.quickSearch();
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _modePanel(SearchData data) {
    final l10n = context.l10n;
    if (data.mode == SearchMode.quick) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenHorizontal,
          AppSpacing.xs,
          AppSpacing.screenHorizontal,
          AppSpacing.md,
        ),
        child: Text(l10n.quickHint, style: AppTypography.bodySecondary),
      );
    }

    if (data.mode == SearchMode.deep) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenHorizontal,
          AppSpacing.xs,
          AppSpacing.screenHorizontal,
          AppSpacing.md,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FreadBanner(
              icon: TablerIcons.alertTriangle,
              message: l10n.deepCostWarning,
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.deepHint,
                    style: AppTypography.bodySecondary,
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                FreadButton(
                  label: l10n.search,
                  onPressed: data.query.trim().isEmpty
                      ? null
                      : () => _submitWithGuard(data),
                  icon: TablerIcons.search,
                ),
              ],
            ),
          ],
        ),
      );
    }

    final days = [
      (7, l10n.day7),
      (30, l10n.day30),
      (90, l10n.day90),
      (0, l10n.all),
    ];
    final hasCustom = data.customSince != null && data.customUntil != null;
    final customLabel = hasCustom
        ? '${DateUtilsFread.formatShortDate(data.customSince, locale: l10n.localeName)} – '
              '${DateUtilsFread.formatShortDate(data.customUntil, locale: l10n.localeName)}'
        : l10n.customRange;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        AppSpacing.xs,
        AppSpacing.screenHorizontal,
        AppSpacing.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.corpusHint,
                  style: AppTypography.bodySecondary,
                ),
              ),
              TextButton.icon(
                onPressed: _reloadIndex,
                icon: const Icon(TablerIcons.refresh, size: 15),
                label: Text(l10n.reloadIndex),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final (value, label) in days)
                FreadChipButton(
                  label: label,
                  selected: !hasCustom && data.corpusDays == value,
                  onTap: () => context.read<SearchCubit>().setCorpusDays(value),
                ),
              FreadChipButton(
                label: customLabel,
                selected: hasCustom,
                onTap: _pickCustomRange,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: FreadButton(
                  label: l10n.exploreLatest,
                  onPressed: () => context.router.push(
                    CorpusLatestRoute(
                      args: CorpusLatestPageArgs(
                        days: data.corpusDays < 0 ? 7 : data.corpusDays,
                      ),
                    ),
                  ),
                  icon: TablerIcons.calendar,
                  variant: FreadButtonVariant.secondary,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              FreadButton(
                label: l10n.search,
                onPressed: data.query.trim().isEmpty
                    ? null
                    : () => _submitWithGuard(data),
                icon: TablerIcons.search,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _progress(SearchData data) {
    final l10n = context.l10n;
    final progress = data.progress;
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
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${l10n.searchProgress}…',
                    style: AppTypography.label,
                  ),
                ),
                TextButton(
                  onPressed: () => context.read<SearchCubit>().cancel(),
                  child: Text(l10n.cancel),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              child: LinearProgressIndicator(
                value: progress?.fraction,
                minHeight: 4,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              [
                '${progress?.done ?? 0}/${progress?.total ?? 0}',
                if (data.mode == SearchMode.corpus)
                  '${progress?.urlsScanned ?? 0} ${l10n.urlsScanned}',
                '${progress?.hits ?? 0} ${l10n.hits}',
                if ((progress?.errors ?? 0) > 0)
                  '${progress!.errors} ${l10n.sitemapErrorsLabel}',
              ].join(' · '),
              style: AppTypography.monoSmall,
            ),
            if (progress?.currentTitle != null &&
                progress!.currentTitle!.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                progress.currentTitle!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.caption,
              ),
            ],
          ],
        ),
      ),
    );
  }

  List<Widget> _results(SearchData data, Failure? failure, bool isLoading) {
    final l10n = context.l10n;
    if (isLoading && data.results.isEmpty) {
      return [const SliverToBoxAdapter(child: FreadLoadingState(count: 3))];
    }
    if (failure != null && data.results.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: FreadErrorState(
            message: context.failureMessage(failure),
            onRetry: () => _submitWithGuard(data),
          ),
        ),
      ];
    }
    if (data.query.trim().isEmpty) {
      return [
        SliverToBoxAdapter(child: _suggestions()),
        if (data.history.isNotEmpty) SliverToBoxAdapter(child: _history(data)),
      ];
    }
    if (data.results.isEmpty &&
        !isLoading &&
        failure == null &&
        data.query.trim().isNotEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: FreadEmptyState(
            title: l10n.searchEmpty,
            body: l10n.searchEmptyBody,
            icon: TablerIcons.search,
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
          itemCount: data.results.length,
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
          itemBuilder: (context, index) {
            final result = data.results[index];
            return BlocBuilder<LibraryCubit, LibraryState>(
              builder: (context, libraryState) {
                final isFav = libraryState.when(
                  initial: (d) => d.isFavorite(result.card.slug),
                  loading: (d) => d.isFavorite(result.card.slug),
                  loaded: (d) => d.isFavorite(result.card.slug),
                  empty: (d) => d.isFavorite(result.card.slug),
                  failure: (_, d) => d.isFavorite(result.card.slug),
                );
                return FreadResultCard(
                  result: result,
                  isFavorite: isFav,
                  onTap: () => context.router.push(
                    ArticleRoute(
                      args: ArticlePageArgs(
                        target: result.card.url,
                        card: result.card,
                        source: result.card.source == ArticleSource.corpus
                            ? ArticleSource.corpus
                            : ArticleSource.search,
                      ),
                    ),
                  ),
                  onLongPress: () => _showCardSheet(result.card),
                );
              },
            );
          },
        ),
      ),
    ];
  }

  Widget _suggestions() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        0,
        AppSpacing.screenHorizontal,
        AppSpacing.md,
      ),
      child: Wrap(
        spacing: AppSpacing.xs,
        runSpacing: AppSpacing.xs,
        children: [
          for (final suggestion in _suggestionChips)
            FreadChipButton(
              label: suggestion,
              selected: false,
              onTap: () => _applyQuery(suggestion),
            ),
        ],
      ),
    );
  }

  Widget _history(SearchData data) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        0,
        AppSpacing.screenHorizontal,
        AppSpacing.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FreadSectionHeader(
            title: l10n.searchHistory,
            trailing: TextButton(
              onPressed: () => context.read<SearchCubit>().clearHistory(),
              child: Text(l10n.clear),
            ),
          ),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final query in data.history)
                FreadChipButton(
                  label: query,
                  selected: false,
                  onTap: () => _applyQuery(query),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
