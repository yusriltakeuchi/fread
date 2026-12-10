// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feed_entities.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FeedSnapshotEntity _$FeedSnapshotEntityFromJson(
  Map<String, dynamic> json,
) => _FeedSnapshotEntity(
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => ArticleCardEntity.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ArticleCardEntity>[],
  randomItems:
      (json['random_items'] as List<dynamic>?)
          ?.map((e) => ArticleCardEntity.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ArticleCardEntity>[],
  unlockedCount: (json['unlocked_count'] as num?)?.toInt(),
  fetchedAt: DateTime.parse(json['fetched_at'] as String),
  isEmpty: json['is_empty'] as bool? ?? false,
  backendError: json['backend_error'] as String?,
);

Map<String, dynamic> _$FeedSnapshotEntityToJson(_FeedSnapshotEntity instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'random_items': instance.randomItems.map((e) => e.toJson()).toList(),
      'unlocked_count': ?instance.unlockedCount,
      'fetched_at': instance.fetchedAt.toIso8601String(),
      'is_empty': instance.isEmpty,
      'backend_error': ?instance.backendError,
    };

_FeedViewEntity _$FeedViewEntityFromJson(
  Map<String, dynamic> json,
) => _FeedViewEntity(
  filter: $enumDecode(
    _$FeedFilterEnumMap,
    json['filter'],
    unknownValue: FeedFilter.latest,
  ),
  cards:
      (json['cards'] as List<dynamic>?)
          ?.map((e) => ArticleCardEntity.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ArticleCardEntity>[],
  page: (json['page'] as num?)?.toInt() ?? 1,
  perPage: (json['per_page'] as num?)?.toInt() ?? 20,
  hasNext: json['has_next'] as bool? ?? false,
  unlockedCount: (json['unlocked_count'] as num?)?.toInt(),
  fetchedAt: json['fetched_at'] == null
      ? null
      : DateTime.parse(json['fetched_at'] as String),
  isStale: json['is_stale'] as bool? ?? false,
  isEmpty: json['is_empty'] as bool? ?? false,
  backendError: json['backend_error'] as String?,
  filterCounts:
      (json['filter_counts'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry($enumDecode(_$FeedFilterEnumMap, k), (e as num).toInt()),
      ) ??
      const <FeedFilter, int>{},
);

Map<String, dynamic> _$FeedViewEntityToJson(_FeedViewEntity instance) =>
    <String, dynamic>{
      'filter': _$FeedFilterEnumMap[instance.filter]!,
      'cards': instance.cards.map((e) => e.toJson()).toList(),
      'page': instance.page,
      'per_page': instance.perPage,
      'has_next': instance.hasNext,
      'unlocked_count': ?instance.unlockedCount,
      'fetched_at': ?instance.fetchedAt?.toIso8601String(),
      'is_stale': instance.isStale,
      'is_empty': instance.isEmpty,
      'backend_error': ?instance.backendError,
      'filter_counts': instance.filterCounts.map(
        (k, e) => MapEntry(_$FeedFilterEnumMap[k]!, e),
      ),
    };

const _$FeedFilterEnumMap = {
  FeedFilter.latest: 'latest',
  FeedFilter.trending: 'trending',
  FeedFilter.week: 'week',
  FeedFilter.long: 'long',
};
