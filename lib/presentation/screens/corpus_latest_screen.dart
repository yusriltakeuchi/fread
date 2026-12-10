import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/corpus_cubit.dart';
import 'package:fread/application/states/search_states.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/utils/date_utils.dart';
import 'package:fread/domain/entities/search/search_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/injection/injector.dart';
import 'package:fread/presentation/widgets/fread_badge.dart';
import 'package:fread/presentation/widgets/fread_image.dart';
import 'package:fread/presentation/widgets/fread_overlays.dart';
import 'package:fread/presentation/widgets/fread_states.dart';
import 'package:fread/routing/router.dart';
import 'package:fread/routing/route_args.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

@RoutePage()
class CorpusLatestScreen extends StatelessWidget {
  const CorpusLatestScreen({super.key, required this.args});

  final CorpusLatestPageArgs args;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CorpusCubit>(
      create: (_) {
        final cubit = getIt<CorpusCubit>();
        cubit.latest(days: args.days, limit: args.limit);
        return cubit;
      },
      child: _CorpusView(args: args),
    );
  }
}

class _CorpusView extends StatefulWidget {
  const _CorpusView({required this.args});

  final CorpusLatestPageArgs args;

  @override
  State<_CorpusView> createState() => _CorpusViewState();
}

class _CorpusViewState extends State<_CorpusView> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _open(CorpusHitEntity hit) async {
    final cubit = context.read<CorpusCubit>();
    final card = await cubit.hydrate(hit);
    if (!mounted) return;
    context.router.push(
      ArticleRoute(
        args: ArticlePageArgs(
          target: hit.url,
          card: card,
          source: ArticleSource.corpus,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: context.l10n.back,
          onPressed: () => context.router.maybePop(),
          icon: const Icon(TablerIcons.arrowLeft),
        ),
        title: Text(l10n.exploreLatest),
      ),
      body: BlocConsumer<CorpusCubit, CorpusState>(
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
          final failure = state.maybeWhen(
            failure: (failure, _) => failure,
            orElse: () => null,
          );
          final data = state.when(
            idle: (data) => data,
            loading: (data) => data,
            loaded: (data) => data,
            empty: (data) => data,
            failure: (_, data) => data,
          );

          if (data.hits.isEmpty && isLoading) {
            return const FreadLoadingState(count: 5);
          }
          if (data.hits.isEmpty && failure != null) {
            return FreadErrorState(
              message: failure.displayMessage,
              onRetry: () => context.read<CorpusCubit>().latest(
                days: widget.args.days,
                limit: widget.args.limit,
              ),
            );
          }
          if (data.hits.isEmpty) {
            return FreadEmptyState(
              title: l10n.searchEmpty,
              body: l10n.corpusHint,
              icon: TablerIcons.calendar,
              actionLabel: l10n.retry,
              onAction: () => context.read<CorpusCubit>().latest(
                days: widget.args.days,
                limit: widget.args.limit,
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => context.read<CorpusCubit>().latest(
              days: widget.args.days,
              limit: widget.args.limit,
            ),
            child: ListView.separated(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenHorizontal,
                AppSpacing.sm,
                AppSpacing.screenHorizontal,
                AppSpacing.xxl,
              ),
              itemCount: data.hits.length + 1,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.xs),
              itemBuilder: (context, index) {
                if (index == 0) {
                  return _header(data, isLoading);
                }
                final hit = data.hits[index - 1];
                return _HitRow(
                  hit: hit,
                  busy: data.hydratingSlug == hit.slug,
                  onTap: () => _open(hit),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _header(CorpusData data, bool isLoading) {
    final l10n = context.l10n;
    final progress = data.progress;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              FreadBadge(
                label: DateUtilsFread.daysLabel(data.days),
                tone: FreadBadgeTone.primary,
                icon: TablerIcons.calendar,
              ),
              const SizedBox(width: AppSpacing.xs),
              FreadBadge(
                label: '${data.hits.length} ${l10n.hits}',
                tone: FreadBadgeTone.neutral,
              ),
              if (isLoading) ...[
                const Spacer(),
                const SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ],
            ],
          ),
          if (isLoading && progress != null) ...[
            const SizedBox(height: AppSpacing.xs),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              child: LinearProgressIndicator(
                value: progress.fraction,
                minHeight: 3,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _HitRow extends StatelessWidget {
  const _HitRow({required this.hit, required this.busy, required this.onTap});

  final CorpusHitEntity hit;
  final bool busy;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        onTap: busy ? null : onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (hit.imageUrl != null && hit.imageUrl!.isNotEmpty)
                FreadImage(
                  url: hit.imageUrl,
                  width: 56,
                  height: 56,
                  borderRadius: AppRadius.sm,
                  semanticLabel: hit.title,
                )
              else
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: const Icon(
                    TablerIcons.fileText,
                    size: 20,
                    color: AppColors.textTertiary,
                  ),
                ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hit.title.isNotEmpty ? hit.title : hit.slug,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.title.copyWith(fontSize: 14.5),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      [
                        if (hit.author != null && hit.author!.isNotEmpty)
                          hit.author!,
                        if (hit.publishedAt != null)
                          DateUtilsFread.relative(
                            hit.publishedAt,
                            locale: context.l10n.localeName,
                          ),
                        '${hit.score}',
                      ].join(' · '),
                      style: AppTypography.monoSmall,
                    ),
                  ],
                ),
              ),
              if (busy)
                const Padding(
                  padding: EdgeInsets.only(left: AppSpacing.xs),
                  child: SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              else if (hit.verified)
                const Icon(
                  TablerIcons.circleCheck,
                  size: 16,
                  color: AppColors.success,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
