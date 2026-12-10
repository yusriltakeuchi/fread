import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/enums/app_enums.dart';

part 'feed_entities.freezed.dart';
part 'feed_entities.g.dart';

@freezed
abstract class FeedSnapshotEntity with _$FeedSnapshotEntity {
  const FeedSnapshotEntity._();

  const factory FeedSnapshotEntity({
    @Default(<ArticleCardEntity>[]) List<ArticleCardEntity> items,
    @Default(<ArticleCardEntity>[]) List<ArticleCardEntity> randomItems,
    int? unlockedCount,
    required DateTime fetchedAt,
    @Default(false) bool isEmpty,
    String? backendError,
  }) = _FeedSnapshotEntity;

  factory FeedSnapshotEntity.fromJson(Map<String, dynamic> json) =>
      _$FeedSnapshotEntityFromJson(json);

  List<ArticleCardEntity> cardsFor(FeedFilter filter, {DateTime? now}) {
    final List<ArticleCardEntity> cards;
    switch (filter) {
      case FeedFilter.trending:
        cards = randomItems.isNotEmpty ? randomItems : items;
      case FeedFilter.week:
        final cutoff = (now ?? DateTime.now()).toUtc().subtract(
          const Duration(days: 7),
        );
        cards = items
            .where(
              (card) =>
                  card.publishedAt != null &&
                  !card.publishedAt!.isBefore(cutoff),
            )
            .toList();
      case FeedFilter.long:
        cards = items.where((card) => card.readingTime >= 12).toList();
      case FeedFilter.latest:
        cards = items;
    }
    return dedupeCards(cards);
  }

  Map<FeedFilter, int> filterCounts({DateTime? now}) => {
    for (final filter in FeedFilter.values)
      filter: cardsFor(filter, now: now).length,
  };
}

@freezed
abstract class FeedViewEntity with _$FeedViewEntity {
  const FeedViewEntity._();

  const factory FeedViewEntity({
    @JsonKey(unknownEnumValue: FeedFilter.latest) required FeedFilter filter,
    @Default(<ArticleCardEntity>[]) List<ArticleCardEntity> cards,
    @Default(1) int page,
    @Default(20) int perPage,
    @Default(false) bool hasNext,
    int? unlockedCount,
    DateTime? fetchedAt,
    @Default(false) bool isStale,
    @Default(false) bool isEmpty,
    String? backendError,
    @Default(<FeedFilter, int>{}) Map<FeedFilter, int> filterCounts,
  }) = _FeedViewEntity;

  factory FeedViewEntity.fromJson(Map<String, dynamic> json) =>
      _$FeedViewEntityFromJson(json);
}

List<ArticleCardEntity> dedupeCards(Iterable<ArticleCardEntity> cards) {
  final seen = <String>{};
  final result = <ArticleCardEntity>[];
  for (final card in cards) {
    if (card.slug.trim().isEmpty) continue;
    if (card.cardType == 'quote' || card.cardType == 'stat') continue;
    if (!seen.add(card.slug)) continue;
    result.add(card);
  }
  return result;
}
