import 'package:dartz/dartz.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/networks/error_handler.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/parsing/feed_parser.dart';
import 'package:fread/core/storage/article_file_store.dart';
import 'package:fread/domain/entities/feed/feed_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/repositories/feed_repository.dart';
import 'package:fread/infrastructure/datasources/feed_remote_data_source.dart';

class FeedRepositoryImpl implements FeedRepository {
  FeedRepositoryImpl({
    required this._remote,
    required this._files,
    String? baseUrl,
  }) : _baseUrl = baseUrl ?? Endpoint.mirrorBase;

  final FeedRemoteDataSource _remote;
  final ArticleFileStore _files;
  final String _baseUrl;

  FeedSnapshotEntity? _memory;
  DateTime? _memoryAt;

  @override
  FutureResult<FeedSnapshotEntity> fetchSnapshot({bool refresh = false}) async {
    final now = DateTime.now();
    if (!refresh &&
        _memory != null &&
        _memoryAt != null &&
        now.difference(_memoryAt!) < Endpoint.feedMemoryTtl) {
      return Right(_memory!);
    }

    if (!refresh) {
      final disk = await _files.readFeedSnapshot();
      if (disk != null &&
          now.difference(disk.fetchedAt) < Endpoint.feedDiskTtl) {
        _memory = disk;
        _memoryAt = now;
        return Right(disk);
      }
    }

    final response = await _remote.fetchHome();
    final failure = response.failureOrNull;
    if (failure != null) return Left(failure);
    final html = response.valueOrNull ?? '';
    try {
      final snapshot = FeedParser.parse(html, baseUrl: _baseUrl);
      _memory = snapshot;
      _memoryAt = now;
      await _files.writeFeedSnapshot(snapshot);
      return Right(snapshot);
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<FeedSnapshotEntity> readCachedSnapshot() async {
    final memory = _memory;
    if (memory != null) return Right(memory);
    final disk = await _files.readFeedSnapshot();
    if (disk == null) {
      return const Left(
        Failure(
          code: ErrorCode.cacheMiss,
          message: 'No cached snapshot',
          displayMessage: 'No saved feed yet.',
        ),
      );
    }
    _memory = disk;
    _memoryAt = DateTime.now();
    return Right(disk);
  }

  @override
  FutureResult<FeedViewEntity> loadView({
    required FeedFilter filter,
    bool refresh = false,
  }) async {
    final snapshotResult = await fetchSnapshot(refresh: refresh);
    return snapshotResult.fold((failure) => Left(failure), (snapshot) {
      final cards = snapshot.cardsFor(filter);
      final page = FeedParser.page(cards, perPage: Endpoint.feedPerPage);
      return Right(
        FeedViewEntity(
          filter: filter,
          cards: page,
          page: 1,
          perPage: Endpoint.feedPerPage,
          hasNext: cards.length > Endpoint.feedPerPage,
          unlockedCount: snapshot.unlockedCount,
          fetchedAt: snapshot.fetchedAt,
          isStale:
              DateTime.now().difference(snapshot.fetchedAt) >
              Endpoint.feedMemoryTtl,
        ),
      );
    });
  }

  /// Additional pages are sliced locally from the same snapshot.
  @override
  FutureResult<FeedViewEntity> loadPage({
    required FeedFilter filter,
    required int page,
    bool refresh = false,
  }) async {
    final snapshotResult = await fetchSnapshot(refresh: refresh);
    return snapshotResult.fold((failure) => Left(failure), (snapshot) {
      final cards = snapshot.cardsFor(filter);
      final start = (page - 1) * Endpoint.feedPerPage;
      final end = (start + Endpoint.feedPerPage).clamp(0, cards.length);
      return Right(
        FeedViewEntity(
          filter: filter,
          cards: start >= cards.length ? const [] : cards.sublist(start, end),
          page: page,
          perPage: Endpoint.feedPerPage,
          hasNext: end < cards.length,
          unlockedCount: snapshot.unlockedCount,
          fetchedAt: snapshot.fetchedAt,
        ),
      );
    });
  }

  void clearMemory() {
    _memory = null;
    _memoryAt = null;
  }
}
