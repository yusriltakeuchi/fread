import 'package:freezed_annotation/freezed_annotation.dart';

part 'article_entities.freezed.dart';
part 'article_entities.g.dart';

@freezed
abstract class ArticleImageEntity with _$ArticleImageEntity {
  const factory ArticleImageEntity({
    required String url,
    required String fullUrl,
    @Default('') String alt,
    @Default('') String caption,
    @Default('') String anchor,
    String? localPath,
  }) = _ArticleImageEntity;

  factory ArticleImageEntity.fromJson(Map<String, dynamic> json) =>
      _$ArticleImageEntityFromJson(json);
}

@freezed
abstract class TocEntryEntity with _$TocEntryEntity {
  const factory TocEntryEntity({
    required String id,
    required String label,
    @Default(1) int level,
  }) = _TocEntryEntity;

  factory TocEntryEntity.fromJson(Map<String, dynamic> json) =>
      _$TocEntryEntityFromJson(json);
}

@freezed
abstract class ArticleEntity with _$ArticleEntity {
  const ArticleEntity._();

  const factory ArticleEntity({
    required String slug,
    required String title,
    @Default('') String subtitle,
    @Default(<String>[]) List<String> authors,
    @Default(<String>[]) List<String> authorAvatars,
    @Default('') String readingTime,
    DateTime? publishedAt,
    DateTime? updatedAt,
    String? imageUrl,
    @Default(true) bool isFree,
    @Default('') String markdown,
    @Default('') String html,
    @Default(<TocEntryEntity>[]) List<TocEntryEntity> tableOfContents,
    @Default(<ArticleImageEntity>[]) List<ArticleImageEntity> images,
    @Default('') String url,
    required String freediumUrl,
    @Default('') String cacheStatus,
    @Default('freedium') String mirrorId,
    required DateTime fetchedAt,
    @Default('') String contentHash,
  }) = _ArticleEntity;

  factory ArticleEntity.fromJson(Map<String, dynamic> json) =>
      _$ArticleEntityFromJson(json);

  String get authorLabel =>
      authors.isEmpty ? 'Unknown author' : authors.join(', ');

  bool get hasBody => html.trim().isNotEmpty || markdown.trim().isNotEmpty;

  bool get hasToc => tableOfContents.isNotEmpty;

  int get imageCount => images.length;
}
