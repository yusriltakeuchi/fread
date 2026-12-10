import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/corpus/corpus_cubit.dart';
import 'package:fread/application/cubits/library/library_cubit.dart';
import 'package:fread/application/states/search/search_states.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/utils/date_utils.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/search/search_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/services/mirror_resolver.dart';
import 'package:fread/injection/injector.dart';
import 'package:fread/presentation/widgets/article/fread_image.dart';
import 'package:fread/presentation/widgets/common/fread_badge.dart';
import 'package:fread/presentation/widgets/common/fread_controls.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:fread/presentation/widgets/feedback/fread_states.dart';
import 'package:fread/routing/route_args.dart';
import 'package:fread/routing/router.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';
import 'package:url_launcher/url_launcher.dart';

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

  Future<void> _showItemSheet(
    CorpusHitEntity hit,
    ArticleCardEntity? hydrated,
  ) async {
    final l10n = context.l10n;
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
    await showFreadSheet<void>(
      context,
      title: card.title,
      children: [
        FreadSheetAction(
          icon: TablerIcons.heart,
          label: l10n.favorite,
          onTap: () {
            Navigator.of(context).pop();
            context.read<LibraryCubit>().toggleFavorite(card);
          },
        ),
        FreadSheetAction(
          icon: TablerIcons.copy,
          label: l10n.copyLink,
          onTap: () {
            Navigator.of(context).pop();
            Clipboard.setData(ClipboardData(text: hit.url));
            showFreadSnackBar(context, l10n.linkCopied);
          },
        ),
        FreadSheetAction(
          icon: TablerIcons.externalLink,
          label: l10n.openOriginal,
          onTap: () {
            Navigator.of(context).pop();
            final uri = Uri.tryParse(hit.url);
            if (uri != null) {
              launchUrl(uri, mode: LaunchMode.externalApplication);
            }
          },
        ),
      ],
    );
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
              icon: TablerIcons.calendar,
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
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenHorizontal,
                AppSpacing.sm,
                AppSpacing.screenHorizontal,
                AppSpacing.xxl,
              ),
              itemCount: data.hits.length + 2,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.xs),
              itemBuilder: (context, index) {
                if (index == 0) {
                  return _header(data, isLoading);
                }
                if (index == data.hits.length + 1) {
                  return Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.sm),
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
                return _HitRow(
                  hit: hit,
                  hydrated: hydrated,
                  busy: data.hydratingSlug == hit.slug,
                  onTap: () => _open(hit),
                  onLongPress: () => _showItemSheet(hit, hydrated),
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
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final (days, label) in ranges)
                FreadChipButton(
                  label: label,
                  selected: !hasCustom && data.days == days,
                  onTap: () => context.read<CorpusCubit>().setDays(days),
                ),
              FreadChipButton(
                label: l10n.customRange,
                selected: hasCustom,
                onTap: _pickCustomRange,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${data.hits.length} ${l10n.hits} · '
                  '${data.sitemapsScanned} ${l10n.sitemapsLabel}',
                  style: AppTypography.monoSmall,
                ),
              ),
              TextButton.icon(
                onPressed: data.isBatchHydrating
                    ? null
                    : () => context.read<CorpusCubit>().hydrateTop(),
                icon: data.isBatchHydrating
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(TablerIcons.sparkles, size: 15),
                label: Text(l10n.fetchRealTitles),
              ),
            ],
          ),
          if ((isLoading || data.isBatchHydrating) && progress != null) ...[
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

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        onTap: busy ? null : onTap,
        onLongPress: onLongPress,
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
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.title.copyWith(fontSize: 14.5),
                    ),
                    const SizedBox(height: 4),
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
                const Padding(
                  padding: EdgeInsets.only(left: AppSpacing.xs),
                  child: SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              else if (hydrated != null || hit.verified)
                const FreadBadge(
                  label: '',
                  tone: FreadBadgeTone.success,
                  icon: TablerIcons.circleCheck,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
