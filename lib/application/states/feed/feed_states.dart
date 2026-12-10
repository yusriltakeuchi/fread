import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fread/core/networks/failure.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/enums/app_enums.dart';

part 'feed_states.freezed.dart';

@freezed
abstract class FeedData with _$FeedData {
  const factory FeedData({
    @Default(FeedFilter.latest) FeedFilter filter,
    @Default(<ArticleCardEntity>[]) List<ArticleCardEntity> cards,
    @Default(1) int page,
    @Default(false) bool hasNext,
    int? unlockedCount,
    DateTime? fetchedAt,
    @Default(false) bool isStale,
    @Default(false) bool isLoadingMore,
    @Default(false) bool usingCache,
    @Default(false) bool isFeedEmpty,
    String? backendError,
    @Default(<FeedFilter, int>{}) Map<FeedFilter, int> filterCounts,
  }) = _FeedData;
}

@freezed
abstract class FeedState with _$FeedState {
  const factory FeedState.initial() = FeedInitial;

  const factory FeedState.loading(FeedData data) = FeedLoading;

  const factory FeedState.loaded(FeedData data) = FeedLoaded;

  const factory FeedState.empty(FeedData data) = FeedEmpty;

  const factory FeedState.offline(FeedData data, Failure failure) = FeedOffline;

  const factory FeedState.failure(Failure failure, FeedData data) = FeedFailure;
}
