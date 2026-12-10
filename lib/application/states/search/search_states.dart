import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fread/core/networks/failure.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/search/search_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';

part 'search_states.freezed.dart';

@freezed
abstract class SearchData with _$SearchData {
  const factory SearchData({
    @Default(SearchMode.quick) SearchMode mode,
    @Default('') String query,
    @Default(<SearchResultEntity>[]) List<SearchResultEntity> results,
    SearchProgressEntity? progress,
    @Default(<String>[]) List<String> history,
    @Default(false) bool isPartial,
    @Default(7) int corpusDays,
    @Default(60) int deepLimit,
    DateTime? customSince,
    DateTime? customUntil,
  }) = _SearchData;
}

@freezed
abstract class SearchState with _$SearchState {
  const factory SearchState.idle(SearchData data) = SearchIdle;

  const factory SearchState.running(SearchData data) = SearchRunning;

  const factory SearchState.completed(SearchData data) = SearchCompleted;

  const factory SearchState.cancelled(SearchData data) = SearchCancelled;

  const factory SearchState.failure(Failure failure, SearchData data) =
      SearchFailure;
}

@freezed
abstract class CorpusData with _$CorpusData {
  const factory CorpusData({
    @Default(7) int days,
    @Default(40) int limit,
    DateTime? customSince,
    DateTime? customUntil,
    @Default(<CorpusHitEntity>[]) List<CorpusHitEntity> hits,
    SearchProgressEntity? progress,
    String? hydratingSlug,
    @Default(false) bool isBatchHydrating,
    @Default(0) int sitemapsScanned,
    @Default(<String, ArticleCardEntity>{})
    Map<String, ArticleCardEntity> hydratedCards,
  }) = _CorpusData;
}

@freezed
abstract class CorpusState with _$CorpusState {
  const factory CorpusState.idle(CorpusData data) = CorpusIdle;

  const factory CorpusState.loading(CorpusData data) = CorpusLoading;

  const factory CorpusState.loaded(CorpusData data) = CorpusLoaded;

  const factory CorpusState.empty(CorpusData data) = CorpusEmpty;

  const factory CorpusState.failure(Failure failure, CorpusData data) =
      CorpusFailure;
}
