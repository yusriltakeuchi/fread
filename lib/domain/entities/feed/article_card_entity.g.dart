// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'article_card_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ArticleCardEntity _$ArticleCardEntityFromJson(Map<String, dynamic> json) =>
    _ArticleCardEntity(
      slug: json['slug'] as String,
      title: json['title'] as String,
      url: json['url'] as String,
      excerpt: json['excerpt'] as String? ?? '',
      creator: json['creator'] as String? ?? '',
      collection: json['collection'] as String? ?? '',
      readingTime: (json['reading_time'] as num?)?.toInt() ?? 0,
      publishedAt: json['published_at'] == null
          ? null
          : DateTime.parse(json['published_at'] as String),
      imageUrl: json['image_url'] as String?,
      originalUrl: json['original_url'] as String?,
      cardType: json['card_type'] as String? ?? 'standard',
      source:
          $enumDecodeNullable(
            _$ArticleSourceEnumMap,
            json['source'],
            unknownValue: ArticleSource.unknown,
          ) ??
          ArticleSource.feed,
    );

Map<String, dynamic> _$ArticleCardEntityToJson(_ArticleCardEntity instance) =>
    <String, dynamic>{
      'slug': instance.slug,
      'title': instance.title,
      'url': instance.url,
      'excerpt': instance.excerpt,
      'creator': instance.creator,
      'collection': instance.collection,
      'reading_time': instance.readingTime,
      'published_at': ?instance.publishedAt?.toIso8601String(),
      'image_url': ?instance.imageUrl,
      'original_url': ?instance.originalUrl,
      'card_type': instance.cardType,
      'source': _$ArticleSourceEnumMap[instance.source]!,
    };

const _$ArticleSourceEnumMap = {
  ArticleSource.feed: 'feed',
  ArticleSource.trending: 'trending',
  ArticleSource.rss: 'rss',
  ArticleSource.corpus: 'corpus',
  ArticleSource.search: 'search',
  ArticleSource.unknown: 'unknown',
};
