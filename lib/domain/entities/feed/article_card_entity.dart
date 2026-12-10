import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fread/domain/enums/app_enums.dart';

part 'article_card_entity.freezed.dart';
part 'article_card_entity.g.dart';

@freezed
abstract class ArticleCardEntity with _$ArticleCardEntity {
  const ArticleCardEntity._();

  const factory ArticleCardEntity({
    required String slug,
    required String title,
    required String url,
    @Default('') String excerpt,
    @Default('') String creator,
    @Default('') String collection,
    @Default(0) int readingTime,
    DateTime? publishedAt,
    String? imageUrl,
    String? originalUrl,
    @Default('standard') String cardType,
    @JsonKey(unknownEnumValue: ArticleSource.unknown)
    @Default(ArticleSource.feed)
    ArticleSource source,
  }) = _ArticleCardEntity;

  factory ArticleCardEntity.fromJson(Map<String, dynamic> json) =>
      _$ArticleCardEntityFromJson(json);

  String get minutesLabel => readingTime > 0 ? '$readingTime min' : '—';

  bool get isReadable => slug.trim().isNotEmpty && title.trim().isNotEmpty;

  String get searchBlob =>
      [title, excerpt, creator, collection, slug].join(' ').toLowerCase();
}
