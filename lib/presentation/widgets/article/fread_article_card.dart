import 'package:flutter/material.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/utils/date_utils.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/search/search_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/presentation/widgets/article/fread_image.dart';
import 'package:fread/presentation/widgets/common/fread_badge.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

class FreadArticleCard extends StatelessWidget {
  const FreadArticleCard({
    super.key,
    required this.card,
    this.onTap,
    this.onLongPress,
    this.isFavorite = false,
    this.hasOffline = false,
    this.showImage = true,
    this.compact = false,
    this.headerTrailing,
  });

  final ArticleCardEntity card;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool isFavorite;
  final bool hasOffline;
  final bool showImage;
  final bool compact;
  final Widget? headerTrailing;

  @override
  Widget build(BuildContext context) {
    final locale = context.l10n.localeName;
    final meta = <String>[
      if (card.creator.isNotEmpty) card.creator,
      if (card.readingTime > 0)
        DateUtilsFread.readingMinutesLabel(card.readingTime, locale: locale),
      if (card.publishedAt != null)
        DateUtilsFread.relative(card.publishedAt, locale: locale),
    ];

    final hasHeader =
        card.collection.isNotEmpty ||
        isFavorite ||
        hasOffline ||
        headerTrailing != null;

    return Semantics(
      button: true,
      label: '${card.title}. ${meta.join(', ')}',
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: InkWell(
          onTap: onTap,
          onLongPress: onLongPress,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          child: Container(
            padding: EdgeInsets.all(compact ? AppSpacing.sm : AppSpacing.md),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.xl),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (hasHeader) ...[
                  Row(
                    children: [
                      if (card.collection.isNotEmpty) ...[
                        Flexible(
                          child: Text(
                            card.collection.toUpperCase(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.monoSmall.copyWith(
                              color: AppColors.primary,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                      ],
                      if (isFavorite)
                        const Icon(
                          TablerIcons.heartFilled,
                          size: 13,
                          color: AppColors.primary,
                        ),
                      if (hasOffline) ...[
                        const SizedBox(width: 4),
                        const Icon(
                          TablerIcons.download,
                          size: 13,
                          color: AppColors.success,
                        ),
                      ],
                      if (headerTrailing != null) ...[
                        const Spacer(),
                        headerTrailing!,
                      ],
                    ],
                  ),
                  const SizedBox(height: 6),
                ],
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            card.title,
                            maxLines: compact ? 2 : 3,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.title.copyWith(
                              fontSize: compact ? 15 : 17,
                              height: 1.3,
                            ),
                          ),
                          if (!compact && card.excerpt.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              card.excerpt,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.bodySecondary.copyWith(
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                          const SizedBox(height: 10),
                          Text(
                            meta.join(' · '),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.monoSmall,
                          ),
                        ],
                      ),
                    ),
                    if (showImage && (card.imageUrl?.isNotEmpty ?? false)) ...[
                      const SizedBox(width: AppSpacing.md),
                      FreadImage(
                        url: card.imageUrl,
                        width: compact ? 68 : 88,
                        height: compact ? 51 : 66,
                        borderRadius: AppRadius.sm,
                        semanticLabel: card.title,
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class FreadResultCard extends StatelessWidget {
  const FreadResultCard({
    super.key,
    required this.result,
    this.onTap,
    this.onLongPress,
    this.isFavorite = false,
  });

  final SearchResultEntity result;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool isFavorite;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isCorpus = result.card.source == ArticleSource.corpus;
    final isUnverifiedCorpus = isCorpus && !result.verified;

    return FreadArticleCard(
      card: result.card,
      onTap: onTap,
      onLongPress: onLongPress,
      isFavorite: isFavorite,
      headerTrailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isCorpus) ...[
            FreadBadge(
              label: l10n.corpusBadge,
              tone: FreadBadgeTone.neutral,
            ),
            const SizedBox(width: 6),
          ],
          if (isUnverifiedCorpus)
            FreadBadge(
              label: l10n.unverified,
              tone: FreadBadgeTone.warning,
            )
          else
            FreadBadge(
              label: result.verified
                  ? l10n.verified
                  : l10n.matchKindLabel(result.matchKind),
              tone: result.verified
                  ? FreadBadgeTone.success
                  : FreadBadgeTone.primary,
              icon: result.verified ? TablerIcons.circleCheck : null,
            ),
          if (result.score > 0) ...[
            const SizedBox(width: 6),
            Text(
              '${result.score}',
              style: AppTypography.monoSmall.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
