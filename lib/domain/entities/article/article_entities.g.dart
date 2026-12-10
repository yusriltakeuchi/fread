// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'article_entities.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ArticleImageEntity _$ArticleImageEntityFromJson(Map<String, dynamic> json) =>
    _ArticleImageEntity(
      url: json['url'] as String,
      fullUrl: json['full_url'] as String,
      alt: json['alt'] as String? ?? '',
      caption: json['caption'] as String? ?? '',
      anchor: json['anchor'] as String? ?? '',
      localPath: json['local_path'] as String?,
    );

Map<String, dynamic> _$ArticleImageEntityToJson(_ArticleImageEntity instance) =>
    <String, dynamic>{
      'url': instance.url,
      'full_url': instance.fullUrl,
      'alt': instance.alt,
      'caption': instance.caption,
      'anchor': instance.anchor,
      'local_path': ?instance.localPath,
    };

_TocEntryEntity _$TocEntryEntityFromJson(Map<String, dynamic> json) =>
    _TocEntryEntity(
      id: json['id'] as String,
      label: json['label'] as String,
      level: (json['level'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$TocEntryEntityToJson(_TocEntryEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'level': instance.level,
    };

_ArticleEntity _$ArticleEntityFromJson(
  Map<String, dynamic> json,
) => _ArticleEntity(
  slug: json['slug'] as String,
  title: json['title'] as String,
  subtitle: json['subtitle'] as String? ?? '',
  authors:
      (json['authors'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  authorAvatars:
      (json['author_avatars'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  readingTime: json['reading_time'] as String? ?? '',
  publishedAt: json['published_at'] == null
      ? null
      : DateTime.parse(json['published_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
  imageUrl: json['image_url'] as String?,
  isFree: json['is_free'] as bool? ?? true,
  markdown: json['markdown'] as String? ?? '',
  html: json['html'] as String? ?? '',
  tableOfContents:
      (json['table_of_contents'] as List<dynamic>?)
          ?.map((e) => TocEntryEntity.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TocEntryEntity>[],
  images:
      (json['images'] as List<dynamic>?)
          ?.map((e) => ArticleImageEntity.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ArticleImageEntity>[],
  url: json['url'] as String? ?? '',
  freediumUrl: json['freedium_url'] as String,
  cacheStatus: json['cache_status'] as String? ?? '',
  mirrorId: json['mirror_id'] as String? ?? 'freedium',
  fetchedAt: DateTime.parse(json['fetched_at'] as String),
  contentHash: json['content_hash'] as String? ?? '',
);

Map<String, dynamic> _$ArticleEntityToJson(
  _ArticleEntity instance,
) => <String, dynamic>{
  'slug': instance.slug,
  'title': instance.title,
  'subtitle': instance.subtitle,
  'authors': instance.authors,
  'author_avatars': instance.authorAvatars,
  'reading_time': instance.readingTime,
  'published_at': ?instance.publishedAt?.toIso8601String(),
  'updated_at': ?instance.updatedAt?.toIso8601String(),
  'image_url': ?instance.imageUrl,
  'is_free': instance.isFree,
  'markdown': instance.markdown,
  'html': instance.html,
  'table_of_contents': instance.tableOfContents.map((e) => e.toJson()).toList(),
  'images': instance.images.map((e) => e.toJson()).toList(),
  'url': instance.url,
  'freedium_url': instance.freediumUrl,
  'cache_status': instance.cacheStatus,
  'mirror_id': instance.mirrorId,
  'fetched_at': instance.fetchedAt.toIso8601String(),
  'content_hash': instance.contentHash,
};
