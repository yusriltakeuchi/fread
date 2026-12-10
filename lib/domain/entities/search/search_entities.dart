import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/enums/app_enums.dart';

part 'search_entities.freezed.dart';
part 'search_entities.g.dart';

@freezed
abstract class SearchCriteriaEntity with _$SearchCriteriaEntity {
  const SearchCriteriaEntity._();

  const factory SearchCriteriaEntity({
    @Default('') String query,
    @JsonKey(unknownEnumValue: SearchMode.quick)
    @Default(SearchMode.quick)
    SearchMode mode,
    DateTime? since,
    DateTime? until,
    @Default(1) int page,
    @Default(20) int perPage,
    @Default(60) int deepLimit,
    @Default(6) int workers,
    @Default(4000) int corpusMaxResults,
    @Default(15) int hydrateLimit,
    @Default(false) bool verifiedOnly,
  }) = _SearchCriteriaEntity;

  factory SearchCriteriaEntity.fromJson(Map<String, dynamic> json) =>
      _$SearchCriteriaEntityFromJson(json);

  bool get isValid => query.trim().isNotEmpty;
}

@freezed
abstract class CorpusSitemapEntity with _$CorpusSitemapEntity {
  const CorpusSitemapEntity._();

  const factory CorpusSitemapEntity({
    required String url,
    required DateTime day,
  }) = _CorpusSitemapEntity;

  factory CorpusSitemapEntity.fromJson(Map<String, dynamic> json) =>
      _$CorpusSitemapEntityFromJson(json);

  /// Cache filename (`medium-YYYY-MM-DD.xml` per `DATA_MODELS.md §11.2`).
  String get filename {
    final y = day.year.toString().padLeft(4, '0');
    final m = day.month.toString().padLeft(2, '0');
    final d = day.day.toString().padLeft(2, '0');
    return 'medium-$y-$m-$d.xml';
  }
}

@freezed
abstract class CorpusHitEntity with _$CorpusHitEntity {
  const factory CorpusHitEntity({
    required String url,
    required String slug,
    @Default('') String title,
    DateTime? publishedAt,
    @Default(0) int score,
    @Default(false) bool verified,
    String? author,
    String? imageUrl,
  }) = _CorpusHitEntity;

  factory CorpusHitEntity.fromJson(Map<String, dynamic> json) =>
      _$CorpusHitEntityFromJson(json);
}

@freezed
abstract class SearchResultEntity with _$SearchResultEntity {
  const factory SearchResultEntity({
    required ArticleCardEntity card,
    @Default(0) int score,
    @JsonKey(unknownEnumValue: SearchMatchKind.title)
    @Default(SearchMatchKind.title)
    SearchMatchKind matchKind,
    @Default('') String snippet,
    @Default(false) bool verified,
    @Default(false) bool isPartial,
  }) = _SearchResultEntity;

  factory SearchResultEntity.fromJson(Map<String, dynamic> json) =>
      _$SearchResultEntityFromJson(json);
}

@freezed
abstract class SearchProgressEntity with _$SearchProgressEntity {
  const SearchProgressEntity._();

  const factory SearchProgressEntity({
    @Default(0) int done,
    @Default(0) int total,
    @Default(0) int urlsScanned,
    @Default(0) int hits,
    @Default(0) int errors,
    String? currentTitle,
  }) = _SearchProgressEntity;

  factory SearchProgressEntity.fromJson(Map<String, dynamic> json) =>
      _$SearchProgressEntityFromJson(json);

  double get fraction => total <= 0 ? 0 : (done / total).clamp(0, 1);
}
