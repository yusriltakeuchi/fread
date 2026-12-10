// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_entities.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FavoriteEntity _$FavoriteEntityFromJson(Map<String, dynamic> json) =>
    _FavoriteEntity(
      card: ArticleCardEntity.fromJson(json['card'] as Map<String, dynamic>),
      savedAt: DateTime.parse(json['saved_at'] as String),
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      hasOffline: json['has_offline'] as bool? ?? false,
      lastOpenedAt: json['last_opened_at'] == null
          ? null
          : DateTime.parse(json['last_opened_at'] as String),
    );

Map<String, dynamic> _$FavoriteEntityToJson(_FavoriteEntity instance) =>
    <String, dynamic>{
      'card': instance.card.toJson(),
      'saved_at': instance.savedAt.toIso8601String(),
      'tags': instance.tags,
      'has_offline': instance.hasOffline,
      'last_opened_at': ?instance.lastOpenedAt?.toIso8601String(),
    };

_OfflineArticleEntity _$OfflineArticleEntityFromJson(
  Map<String, dynamic> json,
) => _OfflineArticleEntity(
  slug: json['slug'] as String,
  title: json['title'] as String,
  canonicalUrl: json['canonical_url'] as String,
  directory: json['directory'] as String,
  savedAt: DateTime.parse(json['saved_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
  lastOpenedAt: json['last_opened_at'] == null
      ? null
      : DateTime.parse(json['last_opened_at'] as String),
  imageCount: (json['image_count'] as num?)?.toInt() ?? 0,
  sizeBytes: (json['size_bytes'] as num?)?.toInt() ?? 0,
  mirrorId: json['mirror_id'] as String? ?? 'freedium',
  partial: json['partial'] as bool? ?? false,
  contentHash: json['content_hash'] as String? ?? '',
);

Map<String, dynamic> _$OfflineArticleEntityToJson(
  _OfflineArticleEntity instance,
) => <String, dynamic>{
  'slug': instance.slug,
  'title': instance.title,
  'canonical_url': instance.canonicalUrl,
  'directory': instance.directory,
  'saved_at': instance.savedAt.toIso8601String(),
  'updated_at': ?instance.updatedAt?.toIso8601String(),
  'last_opened_at': ?instance.lastOpenedAt?.toIso8601String(),
  'image_count': instance.imageCount,
  'size_bytes': instance.sizeBytes,
  'mirror_id': instance.mirrorId,
  'partial': instance.partial,
  'content_hash': instance.contentHash,
};

_HistoryEntryEntity _$HistoryEntryEntityFromJson(Map<String, dynamic> json) =>
    _HistoryEntryEntity(
      slug: json['slug'] as String,
      title: json['title'] as String,
      url: json['url'] as String,
      readAt: DateTime.parse(json['read_at'] as String),
      progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
      source:
          $enumDecodeNullable(
            _$ArticleSourceEnumMap,
            json['source'],
            unknownValue: ArticleSource.unknown,
          ) ??
          ArticleSource.unknown,
      coverUrl: json['cover_url'] as String?,
      mirrorId: json['mirror_id'] as String?,
    );

Map<String, dynamic> _$HistoryEntryEntityToJson(_HistoryEntryEntity instance) =>
    <String, dynamic>{
      'slug': instance.slug,
      'title': instance.title,
      'url': instance.url,
      'read_at': instance.readAt.toIso8601String(),
      'progress': instance.progress,
      'source': _$ArticleSourceEnumMap[instance.source]!,
      'cover_url': ?instance.coverUrl,
      'mirror_id': ?instance.mirrorId,
    };

const _$ArticleSourceEnumMap = {
  ArticleSource.feed: 'feed',
  ArticleSource.trending: 'trending',
  ArticleSource.rss: 'rss',
  ArticleSource.corpus: 'corpus',
  ArticleSource.search: 'search',
  ArticleSource.unknown: 'unknown',
};
