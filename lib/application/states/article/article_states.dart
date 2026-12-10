import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fread/core/networks/failure.dart';
import 'package:fread/domain/entities/article/article_entities.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/enums/app_enums.dart';

part 'article_states.freezed.dart';

@freezed
abstract class ArticleData with _$ArticleData {
  const factory ArticleData({
    @Default('') String target,
    ArticleEntity? article,
    ArticleCardEntity? card,
    @Default(false) bool isFavorite,
    @Default(false) bool hasOfflineCopy,
    @Default(false) bool hasUpdateAvailable,
    @Default(false) bool isDownloading,
    @Default(0.0) double downloadProgress,
    @Default(<String>{}) Set<String> attemptedMirrors,
    @Default(ArticleSource.unknown) ArticleSource source,
    double? resumeProgress,
    String? errorMessage,
    @Default(0) int rateLimitSecondsRemaining,
    String? webFallbackUrl,
    @Default(false) bool canTryAnotherMirror,
  }) = _ArticleData;
}

@freezed
abstract class ArticleState with _$ArticleState {
  const factory ArticleState.initial() = ArticleInitial;

  const factory ArticleState.loading(ArticleData data) = ArticleLoading;

  const factory ArticleState.loaded(ArticleData data) = ArticleLoaded;

  const factory ArticleState.offline(ArticleData data) = ArticleOffline;

  const factory ArticleState.failure(Failure failure, ArticleData data) =
      ArticleFailure;
}

@freezed
abstract class DownloadProgressState with _$DownloadProgressState {
  const factory DownloadProgressState({
    @Default(0.0) double progress,
    @Default(0) int done,
    @Default(0) int total,
    @Default(false) bool isDownloading,
  }) = _DownloadProgressState;
}
