import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/library/library_cubit.dart';
import 'package:fread/application/cubits/search/search_cubit.dart';
import 'package:fread/application/states/search/search_states.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/extensions/state_ext.dart';
import 'package:fread/core/networks/failure.dart';
import 'package:fread/core/utils/date_utils.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/gen/assets.gen.dart';
import 'package:fread/presentation/widgets/article/article_card_actions_sheet.dart';
import 'package:fread/presentation/widgets/article/fread_article_card.dart';
import 'package:fread/presentation/widgets/common/fread_controls.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:fread/presentation/widgets/feedback/fread_states.dart';
import 'package:fread/routing/route_args.dart';
import 'package:fread/routing/router.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

const List<String> _suggestionChips = ['rust', 'design', 'startup', 'ai', 'flutter'];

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
    _controller.selection = TextSelection.collapsed(offset: query.length);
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

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = context.l10n;
    return ScaffoldMessenger(
      child: Scaffold(
        body: SafeArea(
          bottom: false,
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
              final failure = state.maybeWhen(
                failure: (f, _) => f,
                orElse: () => null as Failure?,
              );
              final data = state.current;
              return CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(child: _header(data)),
                  if (data.mode != SearchMode.quick)
                    SliverToBoxAdapter(child: _modeControls(data)),
                  if (isLoading) SliverToBoxAdapter(child: _progress(data)),
                  if (data.isPartial)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          AppSpacing.screenHorizontalW,
                          0,
                          AppSpacing.screenHorizontalW,
                          AppSpacing.smH,
                        ),
                        child: FreadBanner(
                          message: l10n.partialResults,
                          actionLabel: l10n.retry,
                          onAction: () => _submitWithGuard(data),
                        ),
                      ),
                    ),
                  ..._results(data, failure, isLoading),
                  SliverToBoxAdapter(child: Space.h(96)),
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
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontalW,
        AppSpacing.mdH,
        AppSpacing.screenHorizontalW,
        AppSpacing.mdH,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.search,
            style: AppTypography.display.copyWith(
              fontSize: AppSetting.setFontSize(26),
            ),
          ),
          Space.h(AppSpacing.md),
          FreadSearchField(
            controller: _controller,
            hintText: l10n.searchHint,
            onChanged: (value) => context.read<SearchCubit>().setQuery(value),
            onSubmitted: (_) => _submitWithGuard(data),
            onClear: () => context.read<SearchCubit>().setQuery(''),
          ),
          Space.h(AppSpacing.sm),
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

  Widget _modeControls(SearchData data) {
    final l10n = context.l10n;
    if (data.mode == SearchMode.deep) {
      return Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.screenHorizontalW,
          0,
          AppSpacing.screenHorizontalW,
          AppSpacing.mdH,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(l10n.deepHint, style: AppTypography.caption),
            ),
            Space.w(AppSpacing.sm),
            FreadButton(
              label: l10n.search,
              onPressed: data.query.trim().isEmpty
                  ? null
                  : () => _submitWithGuard(data),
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
      padding: EdgeInsets.only(bottom: AppSpacing.mdH),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: AppSpacing.screenPadding,
            child: Row(
              children: [
                for (final (value, label) in days) ...[
                  FreadChipButton(
                    label: label,
                    selected: !hasCustom && data.corpusDays == value,
                    onTap: () =>
                        context.read<SearchCubit>().setCorpusDays(value),
                  ),
                  Space.w(AppSpacing.xs),
                ],
                FreadChipButton(
                  label: customLabel,
                  selected: hasCustom,
                  onTap: _pickCustomRange,
                ),
              ],
            ),
          ),
          Space.h(AppSpacing.sm),
          Padding(
            padding: AppSpacing.screenPadding,
            child: Row(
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
                    variant: FreadButtonVariant.secondary,
                  ),
                ),
                Space.w(AppSpacing.xs),
                IconButton(
                  tooltip: l10n.reloadIndex,
                  onPressed: _reloadIndex,
                  icon: Icon(
                    TablerIcons.refresh,
                    size: AppSetting.setWidth(19),
                  ),
                ),
                Space.w(4),
                FreadButton(
                  label: l10n.search,
                  onPressed: data.query.trim().isEmpty
                      ? null
                      : () => _submitWithGuard(data),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _progress(SearchData data) {
    final l10n = context.l10n;
    final progress = data.progress;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontalW,
        0,
        AppSpacing.screenHorizontalW,
        AppSpacing.mdH,
      ),
      child: Container(
        padding: EdgeInsets.all(AppSpacing.mdW),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: AppRadius.mediumRadius,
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
            Space.h(AppSpacing.xs),
            ClipRRect(
              borderRadius: AppRadius.pillRadius,
              child: LinearProgressIndicator(
                value: progress?.fraction,
                minHeight: AppSetting.setHeight(4),
              ),
            ),
            Space.h(AppSpacing.xs),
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
              Space.h(4),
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
        SliverToBoxAdapter(child: _idleDiscover(data)),
      ];
    }
    if (data.results.isEmpty && !isLoading && failure == null) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: FreadEmptyState(
            title: l10n.searchEmpty,
            body: l10n.searchEmptyBody,
            illustration: Assets.illustrations.emptySearch,
          ),
        ),
      ];
    }

    final favoriteSlugs = context
        .watch<LibraryCubit>()
        .state
        .current
        .favorites
        .map((e) => e.card.slug)
        .toSet();

    return [
      SliverPadding(
        padding: AppSpacing.screenPadding,
        sliver: SliverList.separated(
          itemCount: data.results.length,
          separatorBuilder: (_, _) => Space.h(AppSpacing.sm),
          itemBuilder: (context, index) {
            final result = data.results[index];
            return FreadResultCard(
              result: result,
              isFavorite: favoriteSlugs.contains(result.card.slug),
              onTap: () {
                context.read<SearchCubit>().recordCurrentQuery();
                context.router.push(
                  ArticleRoute(
                    args: ArticlePageArgs(
                      target: result.card.url,
                      card: result.card,
                      source: result.card.source == ArticleSource.corpus
                          ? ArticleSource.corpus
                          : ArticleSource.search,
                    ),
                  ),
                );
              },
              onLongPress: () => showArticleCardActionsSheet(
                context,
                card: result.card,
                showDownload: false,
              ),
            );
          },
        ),
      ),
    ];
  }

  Widget _idleDiscover(SearchData data) {
    final l10n = context.l10n;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontalW,
        AppSpacing.xsH,
        AppSpacing.screenHorizontalW,
        AppSpacing.mdH,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.xsW,
            runSpacing: AppSpacing.xsH,
            children: [
              for (final suggestion in _suggestionChips)
                FreadChipButton(
                  label: suggestion,
                  selected: false,
                  onTap: () => _applyQuery(suggestion),
                ),
            ],
          ),
          if (data.history.isNotEmpty) ...[
            Space.h(AppSpacing.xl),
            Row(
              children: [
                Text(
                  l10n.searchHistory.toUpperCase(),
                  style: AppTypography.monoSmall.copyWith(
                    letterSpacing: 1.2,
                    color: AppColors.textSecondary,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () => context.read<SearchCubit>().clearHistory(),
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.xsW),
                  ),
                  child: Text(l10n.clear),
                ),
              ],
            ),
            Space.h(AppSpacing.xs),
            for (final query in data.history)
              InkWell(
                onTap: () => _applyQuery(query),
                borderRadius: AppRadius.smallRadius,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: AppSetting.setHeight(11),
                    horizontal: AppSetting.setWidth(2),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        TablerIcons.history,
                        size: AppSetting.setWidth(16),
                        color: AppColors.textTertiary,
                      ),
                      Space.w(AppSpacing.sm),
                      Expanded(
                        child: Text(
                          query,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.body,
                        ),
                      ),
                      Icon(
                        TablerIcons.arrowUpRight,
                        size: AppSetting.setWidth(15),
                        color: AppColors.textTertiary,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}
