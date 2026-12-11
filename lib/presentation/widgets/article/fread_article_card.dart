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

    final hasEyebrow = card.collection.isNotEmpty || headerTrailing != null;
    final hasImage =
        showImage && card.imageUrl != null && card.imageUrl!.isNotEmpty;

    return Semantics(
      button: true,
      label: '${card.title}. ${meta.join(', ')}',
      child: Material(
        color: AppColors.surface,
        borderRadius: AppRadius.largeRadius,
        child: InkWell(
          onTap: onTap,
          onLongPress: onLongPress,
          borderRadius: AppRadius.largeRadius,
          child: Container(
            padding: EdgeInsets.all(compact ? AppSpacing.smW : AppSpacing.mdW),
            decoration: BoxDecoration(
              borderRadius: AppRadius.largeRadius,
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (hasEyebrow) ...[
                  if (card.collection.isEmpty && headerTrailing != null)
                    Align(
                      alignment: Alignment.centerRight,
                      child: headerTrailing!,
                    )
                  else
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        if (card.collection.isNotEmpty)
                          Expanded(
                            flex: 2,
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
                        if (headerTrailing != null) ...[
                          Space.w(AppSpacing.xs),
                          Flexible(
                            flex: 3,
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: headerTrailing!,
                            ),
                          ),
                        ],
                      ],
                    ),
                  Space.h(6),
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
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.title.copyWith(
                              fontSize: AppSetting.setFontSize(
                                compact ? 15 : 16,
                              ),
                              height: 1.32,
                            ),
                          ),
                          if (!compact && card.excerpt.isNotEmpty) ...[
                            Space.h(5),
                            Text(
                              card.excerpt,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.bodySecondary.copyWith(
                                fontSize: AppSetting.setFontSize(13),
                                height: 1.45,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (hasImage) ...[
                      Space.w(AppSpacing.md),
                      FreadImage(
                        url: card.imageUrl,
                        width: compact ? 64 : 84,
                        height: compact ? 48 : 64,
                        borderRadius: AppRadius.sm,
                        semanticLabel: card.title,
                      ),
                    ],
                  ],
                ),
                if (meta.isNotEmpty || isFavorite || hasOffline) ...[
                  Space.h(10),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          meta.join(' · '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.monoSmall,
                        ),
                      ),
                      if (isFavorite) ...[
                        Space.w(6),
                        Icon(
                          TablerIcons.heartFilled,
                          size: AppSetting.setWidth(13),
                          color: AppColors.primary,
                        ),
                      ],
                      if (hasOffline) ...[
                        Space.w(6),
                        Icon(
                          TablerIcons.download,
                          size: AppSetting.setWidth(13),
                          color: AppColors.success,
                        ),
                      ],
                    ],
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
      headerTrailing: Wrap(
        spacing: AppSetting.setWidth(6),
        runSpacing: AppSpacing.xxsH,
        crossAxisAlignment: WrapCrossAlignment.center,
        alignment: WrapAlignment.end,
        children: [
          if (isCorpus)
            FreadBadge(
              label: l10n.corpusBadge,
              tone: FreadBadgeTone.neutral,
            ),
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
          if (result.score > 0)
            Text(
              '${result.score}',
              style: AppTypography.monoSmall.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
        ],
      ),
    );
  }
}
