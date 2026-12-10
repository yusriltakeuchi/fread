import 'package:flutter/material.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/utils/date_utils.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/search/search_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/presentation/widgets/fread_badge.dart';
import 'package:fread/presentation/widgets/fread_image.dart';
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
  });

  final ArticleCardEntity card;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool isFavorite;
  final bool hasOffline;
  final bool showImage;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final meta = <String>[
      if (card.creator.isNotEmpty) card.creator,
      if (card.readingTime > 0) card.minutesLabel,
      if (card.publishedAt != null)
        DateUtilsFread.relative(
          card.publishedAt,
          locale: context.l10n.localeName,
        ),
    ];

    return Semantics(
      button: true,
      label: '${card.title}. ${meta.join(', ')}',
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: InkWell(
          onTap: onTap,
          onLongPress: onLongPress,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: Container(
            padding: EdgeInsets.all(compact ? AppSpacing.sm : AppSpacing.md),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                        ],
                      ),
                      if (card.collection.isNotEmpty ||
                          isFavorite ||
                          hasOffline)
                        const SizedBox(height: 6),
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
                    width: compact ? 60 : 82,
                    height: compact ? 60 : 82,
                    borderRadius: AppRadius.md,
                    semanticLabel: card.title,
                  ),
                ],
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
  });

  final SearchResultEntity result;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final kind = switch (result.matchKind) {
      SearchMatchKind.title => 'TITLE',
      SearchMatchKind.creator => 'AUTHOR',
      SearchMatchKind.collection => 'COLLECTION',
      SearchMatchKind.excerpt => 'SUMMARY',
      SearchMatchKind.slug => 'SLUG',
      SearchMatchKind.body => 'BODY',
      SearchMatchKind.verified => 'VERIFIED',
    };
    return Stack(
      children: [
        FreadArticleCard(
          card: result.card,
          onTap: onTap,
          onLongPress: onLongPress,
        ),
        Positioned(
          top: AppSpacing.md,
          right: AppSpacing.md,
          child: FreadBadge(
            label: result.verified ? 'VERIFIED' : kind,
            tone: result.verified
                ? FreadBadgeTone.success
                : FreadBadgeTone.primary,
            icon: result.verified ? TablerIcons.circleCheck : null,
          ),
        ),
      ],
    );
  }
}
