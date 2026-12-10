import 'package:dartz/dartz.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/library/download_models.dart';
import 'package:fread/domain/entities/library/library_entities.dart';

abstract interface class LibraryRepository {
  FutureResult<List<FavoriteEntity>> favorites();

  FutureResult<Unit> toggleFavorite(ArticleCardEntity card);

  FutureResult<List<OfflineArticleEntity>> offline();

  FutureResult<List<HistoryEntryEntity>> history();

  FutureResult<Unit> recordHistory(HistoryEntryEntity entry);

  FutureResult<Unit> clearHistory();

  FutureResult<Unit> deleteOffline(String slug);

  FutureResult<Unit> deleteAllOffline();

  FutureResult<Unit> deleteNonFavorites();

  FutureResult<Unit> clearCorpusCache();

  FutureResult<Unit> clearFeedSnapshot();

  FutureResult<StorageStats> storageStats();

  FutureResult<int> evictToBudget(int budgetMb);

  Future<void> touchOfflineOpened(String slug);

  Future<bool> isFavorite(String slug);
}
