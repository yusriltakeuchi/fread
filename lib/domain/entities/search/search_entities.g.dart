// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_entities.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SearchCriteriaEntity _$SearchCriteriaEntityFromJson(
  Map<String, dynamic> json,
) => _SearchCriteriaEntity(
  query: json['query'] as String? ?? '',
  mode:
      $enumDecodeNullable(
        _$SearchModeEnumMap,
        json['mode'],
        unknownValue: SearchMode.quick,
      ) ??
      SearchMode.quick,
  since: json['since'] == null ? null : DateTime.parse(json['since'] as String),
  until: json['until'] == null ? null : DateTime.parse(json['until'] as String),
  page: (json['page'] as num?)?.toInt() ?? 1,
  perPage: (json['per_page'] as num?)?.toInt() ?? 20,
  deepLimit: (json['deep_limit'] as num?)?.toInt() ?? 60,
  workers: (json['workers'] as num?)?.toInt() ?? 6,
  corpusMaxResults: (json['corpus_max_results'] as num?)?.toInt() ?? 4000,
  hydrateLimit: (json['hydrate_limit'] as num?)?.toInt() ?? 15,
  verifiedOnly: json['verified_only'] as bool? ?? false,
);

Map<String, dynamic> _$SearchCriteriaEntityToJson(
  _SearchCriteriaEntity instance,
) => <String, dynamic>{
  'query': instance.query,
  'mode': _$SearchModeEnumMap[instance.mode]!,
  'since': ?instance.since?.toIso8601String(),
  'until': ?instance.until?.toIso8601String(),
  'page': instance.page,
  'per_page': instance.perPage,
  'deep_limit': instance.deepLimit,
  'workers': instance.workers,
  'corpus_max_results': instance.corpusMaxResults,
  'hydrate_limit': instance.hydrateLimit,
  'verified_only': instance.verifiedOnly,
};

const _$SearchModeEnumMap = {
  SearchMode.quick: 'quick',
  SearchMode.deep: 'deep',
  SearchMode.corpus: 'corpus',
};

_CorpusSitemapEntity _$CorpusSitemapEntityFromJson(Map<String, dynamic> json) =>
    _CorpusSitemapEntity(
      url: json['url'] as String,
      day: DateTime.parse(json['day'] as String),
    );

Map<String, dynamic> _$CorpusSitemapEntityToJson(
  _CorpusSitemapEntity instance,
) => <String, dynamic>{
  'url': instance.url,
  'day': instance.day.toIso8601String(),
};

_CorpusHitEntity _$CorpusHitEntityFromJson(Map<String, dynamic> json) =>
    _CorpusHitEntity(
      url: json['url'] as String,
      slug: json['slug'] as String,
      title: json['title'] as String? ?? '',
      publishedAt: json['published_at'] == null
          ? null
          : DateTime.parse(json['published_at'] as String),
      score: (json['score'] as num?)?.toInt() ?? 0,
      verified: json['verified'] as bool? ?? false,
      author: json['author'] as String?,
      imageUrl: json['image_url'] as String?,
    );

Map<String, dynamic> _$CorpusHitEntityToJson(_CorpusHitEntity instance) =>
    <String, dynamic>{
      'url': instance.url,
      'slug': instance.slug,
      'title': instance.title,
      'published_at': ?instance.publishedAt?.toIso8601String(),
      'score': instance.score,
      'verified': instance.verified,
      'author': ?instance.author,
      'image_url': ?instance.imageUrl,
    };

_SearchResultEntity _$SearchResultEntityFromJson(Map<String, dynamic> json) =>
    _SearchResultEntity(
      card: ArticleCardEntity.fromJson(json['card'] as Map<String, dynamic>),
      score: (json['score'] as num?)?.toInt() ?? 0,
      matchKind:
          $enumDecodeNullable(
            _$SearchMatchKindEnumMap,
            json['match_kind'],
            unknownValue: SearchMatchKind.title,
          ) ??
          SearchMatchKind.title,
      snippet: json['snippet'] as String? ?? '',
      verified: json['verified'] as bool? ?? false,
      isPartial: json['is_partial'] as bool? ?? false,
    );

Map<String, dynamic> _$SearchResultEntityToJson(_SearchResultEntity instance) =>
    <String, dynamic>{
      'card': instance.card.toJson(),
      'score': instance.score,
      'match_kind': _$SearchMatchKindEnumMap[instance.matchKind]!,
      'snippet': instance.snippet,
      'verified': instance.verified,
      'is_partial': instance.isPartial,
    };

const _$SearchMatchKindEnumMap = {
  SearchMatchKind.title: 'title',
  SearchMatchKind.creator: 'creator',
  SearchMatchKind.collection: 'collection',
  SearchMatchKind.excerpt: 'excerpt',
  SearchMatchKind.slug: 'slug',
  SearchMatchKind.body: 'body',
  SearchMatchKind.verified: 'verified',
};

_SearchProgressEntity _$SearchProgressEntityFromJson(
  Map<String, dynamic> json,
) => _SearchProgressEntity(
  done: (json['done'] as num?)?.toInt() ?? 0,
  total: (json['total'] as num?)?.toInt() ?? 0,
  urlsScanned: (json['urls_scanned'] as num?)?.toInt() ?? 0,
  hits: (json['hits'] as num?)?.toInt() ?? 0,
  errors: (json['errors'] as num?)?.toInt() ?? 0,
  currentTitle: json['current_title'] as String?,
);

Map<String, dynamic> _$SearchProgressEntityToJson(
  _SearchProgressEntity instance,
) => <String, dynamic>{
  'done': instance.done,
  'total': instance.total,
  'urls_scanned': instance.urlsScanned,
  'hits': instance.hits,
  'errors': instance.errors,
  'current_title': ?instance.currentTitle,
};
