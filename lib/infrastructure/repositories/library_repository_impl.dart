import 'package:dartz/dartz.dart';
import 'package:fread/core/networks/error_handler.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/storage/library_store.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/library/library_entities.dart';
import 'package:fread/domain/repositories/library_repository.dart';

class LibraryRepositoryImpl implements LibraryRepository {
  LibraryRepositoryImpl(this._store);

  final LibraryStore _store;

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
  Future<bool> isFavorite(String slug) => _store.isFavorite(slug);
}
