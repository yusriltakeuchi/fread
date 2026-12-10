import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/search_cubit.dart';
import 'package:fread/application/states/search_states.dart';
import 'package:fread/config/app_config.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/networks/error_handler.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/presentation/widgets/fread_article_card.dart';
import 'package:fread/presentation/widgets/fread_badge.dart';
import 'package:fread/presentation/widgets/fread_controls.dart';
import 'package:fread/presentation/widgets/fread_overlays.dart';
import 'package:fread/presentation/widgets/fread_states.dart';
import 'package:fread/routing/router.dart';
import 'package:fread/routing/route_args.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

@RoutePage()
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen>
    with AutomaticKeepAliveClientMixin {
  final _controller = TextEditingController();
  Timer? _debounce;

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    final cubit = context.read<SearchCubit>();
    cubit.setQuery(value);
    _debounce?.cancel();
    final mode = cubit.state.when(
      idle: (data) => data.mode,
      running: (data) => data.mode,
      completed: (data) => data.mode,
      cancelled: (data) => data.mode,
      failure: (_, data) => data.mode,
    );
    if (mode != SearchMode.quick) return;
    if (value.trim().isEmpty) {
      cubit.quickSearch();
      return;
    }
    _debounce = Timer(AppConfig.searchDebounce, cubit.quickSearch);
  }

  void _applyHistory(String query) {
    _controller.text = query;
    final cubit = context.read<SearchCubit>()..setQuery(query);
    cubit.submit();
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
                    showFreadSnackBar(context, failure.displayMessage),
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
                          onAction: () => context.read<SearchCubit>().submit(),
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
            onChanged: _onChanged,
            onSubmitted: (_) => context.read<SearchCubit>().submit(),
            onClear: () => context.read<SearchCubit>().quickSearch(),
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
              if (mode == SearchMode.quick && data.query.isNotEmpty) {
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
        child: Row(
          children: [
            Expanded(
              child: Text(l10n.deepHint, style: AppTypography.bodySecondary),
            ),
            FreadButton(
              label: l10n.search,
              onPressed: data.query.trim().isEmpty
                  ? null
                  : () => context.read<SearchCubit>().submit(),
              icon: TablerIcons.search,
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
          Text(l10n.corpusHint, style: AppTypography.bodySecondary),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final (value, label) in days)
                FreadChipButton(
                  label: label,
                  selected: data.corpusDays == value,
                  onTap: () => context.read<SearchCubit>().setCorpusDays(value),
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
                      args: CorpusLatestPageArgs(days: data.corpusDays),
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
                    : () => context.read<SearchCubit>().submit(),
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
                value: progress?.fraction ?? 0,
                minHeight: 4,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              '${progress?.done ?? 0}/${progress?.total ?? 0}'
              ' · ${progress?.urlsScanned ?? 0} ${l10n.urlsScanned}'
              ' · ${progress?.hits ?? 0} ${l10n.hits}',
              style: AppTypography.monoSmall,
            ),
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
            message: failure.displayMessage,
            onRetry: () => context.read<SearchCubit>().submit(),
          ),
        ),
      ];
    }
    if (data.query.trim().isEmpty) {
      return [
        if (data.history.isNotEmpty)
          SliverToBoxAdapter(child: _history(data))
        else
          SliverToBoxAdapter(
            child: FreadEmptyState(
              title: l10n.searchHint,
              body: l10n.quickHint,
              icon: TablerIcons.search,
            ),
          ),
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
            return FreadResultCard(
              result: result,
              onTap: () => context.router.push(
                ArticleRoute(
                  args: ArticlePageArgs(
                    target: result.card.url,
                    card: result.card,
                    source: ArticleSource.search,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    ];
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
                  onTap: () => _applyHistory(query),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
