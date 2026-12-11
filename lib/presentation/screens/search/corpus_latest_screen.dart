import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/corpus/corpus_cubit.dart';
import 'package:fread/application/states/search/search_states.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/extensions/state_ext.dart';
import 'package:fread/core/utils/date_utils.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/search/search_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/services/mirror_resolver.dart';
import 'package:fread/gen/assets.gen.dart';
import 'package:fread/injection/injector.dart';
import 'package:fread/presentation/widgets/article/article_card_actions_sheet.dart';
import 'package:fread/presentation/widgets/article/fread_image.dart';
import 'package:fread/presentation/widgets/common/fread_controls.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:fread/presentation/widgets/feedback/fread_states.dart';
import 'package:fread/routing/route_args.dart';
import 'package:fread/routing/router.dart';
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
    if (card == null) {
      final l10n = context.l10n;
      final resolver = getIt<MirrorResolver>();
      final webSource = Endpoint.mirrorCatalog.firstWhere(
        (s) => s.kind == MirrorKind.web,
        orElse: () => Endpoint.mirrorCatalog.first,
      );
      final webUrl = resolver.build(webSource, hit.url);
      showFreadSnackBar(
        context,
        l10n.errorParse,
        actionLabel: l10n.openInWebView,
        onAction: () => context.router.push(
          WebFallbackRoute(
            args: WebFallbackPageArgs(url: webUrl, title: hit.title),
          ),
        ),
      );
      return;
    }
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
    await context.read<CorpusCubit>().setCustomRange(picked.start, picked.end);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: l10n.back,
          onPressed: () => context.router.maybePop(),
          icon: const Icon(TablerIcons.arrowLeft),
        ),
        title: Text(l10n.exploreLatest),
        actions: [
          IconButton(
            tooltip: l10n.reloadIndex,
            onPressed: () => context.read<CorpusCubit>().reloadIndex(),
            icon: const Icon(TablerIcons.refresh),
          ),
        ],
      ),
      body: BlocConsumer<CorpusCubit, CorpusState>(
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
          final failure = state.maybeWhen(
            failure: (failure, _) => failure,
            orElse: () => null,
          );
          final data = state.current;

          if (data.hits.isEmpty && isLoading) {
            return const FreadLoadingState(count: 5);
          }
          if (data.hits.isEmpty && failure != null) {
            return FreadErrorState(
              message: context.failureMessage(failure),
              onRetry: () => context.read<CorpusCubit>().latest(
                days: data.days,
                limit: data.limit,
              ),
            );
          }
          if (data.hits.isEmpty) {
            return FreadEmptyState(
              title: l10n.searchEmpty,
              body: l10n.corpusHint,
              illustration: Assets.illustrations.emptySearch,
              actionLabel: l10n.retry,
              onAction: () => context.read<CorpusCubit>().latest(
                days: data.days,
                limit: data.limit,
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => context.read<CorpusCubit>().reloadIndex(),
            child: ListView.separated(
              controller: _scrollController,
              padding: EdgeInsets.fromLTRB(
                AppSpacing.screenHorizontalW,
                AppSpacing.smH,
                AppSpacing.screenHorizontalW,
                AppSpacing.xxlH,
              ),
              itemCount: data.hits.length + 2,
              separatorBuilder: (_, _) => Space.h(AppSpacing.xs),
              itemBuilder: (context, index) {
                if (index == 0) {
                  return _header(data, isLoading);
                }
                if (index == data.hits.length + 1) {
                  return Padding(
                    padding: EdgeInsets.only(top: AppSpacing.smH),
                    child: Center(
                      child: FreadButton(
                        label: l10n.loadMore,
                        variant: FreadButtonVariant.secondary,
                        isLoading: isLoading,
                        onPressed: () => context.read<CorpusCubit>().loadMore(),
                      ),
                    ),
                  );
                }
                final hit = data.hits[index - 1];
                final hydrated = data.hydratedCards[hit.slug];
                final card =
                    hydrated ??
                    ArticleCardEntity(
                      slug: hit.slug,
                      title: hit.title.isNotEmpty ? hit.title : hit.slug,
                      url: hit.url,
                      publishedAt: hit.publishedAt,
                      originalUrl: hit.url,
                      source: ArticleSource.corpus,
                    );
                return _HitRow(
                  hit: hit,
                  hydrated: hydrated,
                  busy: data.hydratingSlug == hit.slug,
                  onTap: () => _open(hit),
                  onLongPress: () => showArticleCardActionsSheet(
                    context,
                    card: card,
                    showDownload: false,
                  ),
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
    final hasCustom = data.customSince != null && data.customUntil != null;
    final ranges = [
      (7, l10n.day7),
      (30, l10n.day30),
      (90, l10n.day90),
      (0, l10n.all),
    ];

    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.smH),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final (days, label) in ranges) ...[
                  FreadChipButton(
                    label: label,
                    selected: !hasCustom && data.days == days,
                    onTap: () => context.read<CorpusCubit>().setDays(days),
                  ),
                  Space.w(AppSpacing.xs),
                ],
                FreadChipButton(
                  label: l10n.customRange,
                  selected: hasCustom,
                  onTap: _pickCustomRange,
                ),
              ],
            ),
          ),
          Space.h(AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${data.hits.length} ${l10n.hits} · '
                  '${data.sitemapsScanned} ${l10n.sitemapsLabel}',
                  style: AppTypography.monoSmall,
                ),
              ),
              TextButton(
                onPressed: data.isBatchHydrating
                    ? null
                    : () => context.read<CorpusCubit>().hydrateTop(),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (data.isBatchHydrating) ...[
                      SizedBox(
                        width: AppSetting.setWidth(14),
                        height: AppSetting.setWidth(14),
                        child: const CircularProgressIndicator(strokeWidth: 2),
                      ),
                      Space.w(AppSpacing.xs),
                    ],
                    Text(l10n.fetchRealTitles),
                  ],
                ),
              ),
            ],
          ),
          if ((isLoading || data.isBatchHydrating) && progress != null) ...[
            Space.h(AppSpacing.xs),
            ClipRRect(
              borderRadius: AppRadius.pillRadius,
              child: LinearProgressIndicator(
                value: progress.fraction,
                minHeight: AppSetting.setHeight(3),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _HitRow extends StatelessWidget {
  const _HitRow({
    required this.hit,
    required this.hydrated,
    required this.busy,
    required this.onTap,
    required this.onLongPress,
  });

  final CorpusHitEntity hit;
  final ArticleCardEntity? hydrated;
  final bool busy;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final title = hydrated?.title ?? (hit.title.isNotEmpty ? hit.title : hit.slug);
    final imageUrl = hydrated?.imageUrl ?? hit.imageUrl;
    final author = hydrated?.creator.isNotEmpty == true
        ? hydrated!.creator
        : hit.author;
    final publishedAt = hydrated?.publishedAt ?? hit.publishedAt;

    final thumbSize = AppSetting.setWidth(56);
    final spinnerSize = AppSetting.setWidth(16);
    return Material(
      color: AppColors.surface,
      borderRadius: AppRadius.mediumRadius,
      child: InkWell(
        onTap: busy ? null : onTap,
        onLongPress: onLongPress,
        borderRadius: AppRadius.mediumRadius,
        child: Container(
          padding: EdgeInsets.all(AppSpacing.smW),
          decoration: BoxDecoration(
            borderRadius: AppRadius.mediumRadius,
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (imageUrl != null && imageUrl.isNotEmpty)
                FreadImage(
                  url: imageUrl,
                  width: 56,
                  height: 56,
                  borderRadius: AppRadius.sm,
                  semanticLabel: title,
                )
              else
                Container(
                  width: thumbSize,
                  height: thumbSize,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainer,
                    borderRadius: AppRadius.smallRadius,
                  ),
                  child: Icon(
                    TablerIcons.fileText,
                    size: AppSetting.setWidth(20),
                    color: AppColors.textTertiary,
                  ),
                ),
              Space.w(AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.title.copyWith(
                        fontSize: AppSetting.setFontSize(14.5),
                      ),
                    ),
                    Space.h(4),
                    Text(
                      [
                        if (author != null && author.isNotEmpty) author,
                        if (publishedAt != null)
                          DateUtilsFread.relative(
                            publishedAt,
                            locale: context.l10n.localeName,
                          ),
                      ].join(' · '),
                      style: AppTypography.monoSmall,
                    ),
                  ],
                ),
              ),
              if (busy)
                Padding(
                  padding: EdgeInsets.only(left: AppSpacing.xsW),
                  child: SizedBox(
                    width: spinnerSize,
                    height: spinnerSize,
                    child: const CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              else if (hydrated != null || hit.verified)
                Padding(
                  padding: EdgeInsets.only(left: AppSpacing.xsW),
                  child: Icon(
                    TablerIcons.circleCheck,
                    size: AppSetting.setWidth(16),
                    color: AppColors.success,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
