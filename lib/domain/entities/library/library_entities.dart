import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/enums/app_enums.dart';

part 'library_entities.freezed.dart';
part 'library_entities.g.dart';

@freezed
abstract class FavoriteEntity with _$FavoriteEntity {
  const factory FavoriteEntity({
    required ArticleCardEntity card,
    required DateTime savedAt,
    @Default(<String>[]) List<String> tags,
    @Default(false) bool hasOffline,
    DateTime? lastOpenedAt,
  }) = _FavoriteEntity;

  factory FavoriteEntity.fromJson(Map<String, dynamic> json) =>
      _$FavoriteEntityFromJson(json);
}

@freezed
abstract class OfflineArticleEntity with _$OfflineArticleEntity {
  const factory OfflineArticleEntity({
    required String slug,
    required String title,
    required String canonicalUrl,
    required String directory,
    required DateTime savedAt,
    DateTime? updatedAt,
    DateTime? lastOpenedAt,
    @Default(0) int imageCount,
    @Default(0) int sizeBytes,
    @Default('freedium') String mirrorId,
    @Default(false) bool partial,
    @Default('') String contentHash,
  }) = _OfflineArticleEntity;

  factory OfflineArticleEntity.fromJson(Map<String, dynamic> json) =>
      _$OfflineArticleEntityFromJson(json);
}

@freezed
abstract class HistoryEntryEntity with _$HistoryEntryEntity {
  const factory HistoryEntryEntity({
    required String slug,
    required String title,
    required String url,
    required DateTime readAt,
    @Default(0.0) double progress,
    @JsonKey(unknownEnumValue: ArticleSource.unknown)
    @Default(ArticleSource.unknown)
    ArticleSource source,
    String? coverUrl,
    String? mirrorId,
  }) = _HistoryEntryEntity;

  factory HistoryEntryEntity.fromJson(Map<String, dynamic> json) =>
      _$HistoryEntryEntityFromJson(json);
}
