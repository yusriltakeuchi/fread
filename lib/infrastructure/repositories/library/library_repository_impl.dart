import 'package:dartz/dartz.dart';
import 'package:fread/core/networks/error_handler.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/storage/library_store.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/library/download_models.dart';
import 'package:fread/domain/entities/library/library_entities.dart';
import 'package:fread/domain/repositories/library/library_repository.dart';

class LibraryRepositoryImpl implements LibraryRepository {
  LibraryRepositoryImpl(this._store, {this.onFeedCleared});

  final LibraryStore _store;
  final void Function()? onFeedCleared;

  @override
  FutureResult<List<FavoriteEntity>> favorites() async {
    try {
      return Right(await _store.favorites());
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<Unit> toggleFavorite(ArticleCardEntity card) async {
    try {
      await _store.toggleFavorite(card);
      return const Right(unit);
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<List<OfflineArticleEntity>> offline() async {
    try {
      return Right(await _store.offline());
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<List<HistoryEntryEntity>> history() async {
    try {
      return Right(await _store.history());
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<Unit> recordHistory(HistoryEntryEntity entry) async {
    try {
      await _store.recordHistory(entry);
      return const Right(unit);
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<Unit> clearHistory() async {
    try {
      await _store.clearHistory();
      return const Right(unit);
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<Unit> deleteOffline(String slug) async {
    try {
      await _store.deleteOffline(slug);
      return const Right(unit);
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<Unit> deleteAllOffline() async {
    try {
      await _store.deleteAllOffline();
      return const Right(unit);
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<Unit> deleteNonFavorites() async {
    try {
      await _store.deleteNonFavorites();
      return const Right(unit);
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<Unit> clearCorpusCache() async {
    try {
      await _store.clearCorpusCache();
      return const Right(unit);
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<Unit> clearFeedSnapshot() async {
    try {
      await _store.clearFeedSnapshot();
      onFeedCleared?.call();
      return const Right(unit);
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<StorageStats> storageStats() async {
    try {
      return Right(await _store.storageStats());
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<int> evictToBudget(int budgetMb) async {
    try {
      return Right(await _store.evictToBudget(budgetMb));
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  Future<void> touchOfflineOpened(String slug) =>
      _store.touchOfflineOpened(slug);

  @override
  Future<bool> isFavorite(String slug) => _store.isFavorite(slug);
}
