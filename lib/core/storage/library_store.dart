import 'package:fread/core/storage/app_preferences.dart';
import 'package:fread/core/storage/article_file_store.dart';
import 'package:fread/core/storage/corpus_cache_store.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/library/download_models.dart';
import 'package:fread/domain/entities/library/library_entities.dart';

class LibraryStore {
  LibraryStore({
    required this._prefs,
    required this._files,
    this._corpus,
  });

  final AppPreferences _prefs;
  final ArticleFileStore _files;
  final CorpusCacheStore? _corpus;

  Future<List<FavoriteEntity>> favorites() async {
    final offline = await _files.listOffline();
    final offlineSlugs = offline.map((e) => e.slug).toSet();
    return _prefs
        .readFavorites()
        .map(
          (favorite) => favorite.copyWith(
            hasOffline: offlineSlugs.contains(favorite.card.slug),
          ),
        )
        .toList()
      ..sort((a, b) => b.savedAt.compareTo(a.savedAt));
  }

  Future<Set<String>> favoriteSlugs() async =>
      _prefs.readFavorites().map((favorite) => favorite.card.slug).toSet();

  Future<bool> isFavorite(String slug) async =>
      _prefs.readFavorites().any((favorite) => favorite.card.slug == slug);

  Future<bool> toggleFavorite(ArticleCardEntity card) async {
    final current = _prefs.readFavorites();
    final exists = current.any((favorite) => favorite.card.slug == card.slug);
    if (exists) {
      current.removeWhere((favorite) => favorite.card.slug == card.slug);
      await _prefs.writeFavorites(current);
      return false;
    }
    final offline = await _files.listOffline();
    current.add(
      FavoriteEntity(
        card: card,
        savedAt: DateTime.now().toUtc(),
        hasOffline: offline.any((item) => item.slug == card.slug),
      ),
    );
    await _prefs.writeFavorites(current);
    return true;
  }

  Future<List<OfflineArticleEntity>> offline() => _files.listOffline();

  Future<List<HistoryEntryEntity>> history() async {
    final history = _prefs.readHistory()
      ..sort((a, b) => b.readAt.compareTo(a.readAt));
    return history;
  }

  Future<void> recordHistory(HistoryEntryEntity entry) async {
    final current = _prefs.readHistory();
    current.removeWhere((item) => item.slug == entry.slug);
    current.insert(0, entry.copyWith(progress: entry.progress.clamp(0.0, 1.0)));
    if (current.length > 500) current.removeRange(500, current.length);
    await _prefs.writeHistory(current);
  }

  Future<void> clearHistory() => _prefs.writeHistory(const []);

  Future<void> deleteOffline(String slug) => _files.deleteOffline(slug);

  Future<void> deleteAllOffline() => _files.deleteAllOffline();

  Future<void> deleteNonFavorites() async {
    await _files.deleteNonFavorites(await favoriteSlugs());
  }

  Future<void> clearCorpusCache() async {
    await _corpus?.clear();
  }

  Future<void> clearFeedSnapshot() => _files.clearFeedSnapshot();

  Future<void> touchOfflineOpened(String slug) async {
    await _files.touchOpened(slug);
    final current = _prefs.readFavorites();
    final idx = current.indexWhere((f) => f.card.slug == slug);
    if (idx >= 0) {
      current[idx] = current[idx].copyWith(
        lastOpenedAt: DateTime.now().toUtc(),
      );
      await _prefs.writeFavorites(current);
    }
  }

  Future<int> evictToBudget(int budgetMb) async {
    final clampedMb = budgetMb.clamp(100, 1000);
    final corpusStats = await _corpus?.stats();
    final feedBytes = await _files.feedSnapshotBytes();
    return _files.evictToBudget(
      budgetBytes: clampedMb * 1024 * 1024,
      favoriteSlugs: await favoriteSlugs(),
      additionalUsedBytes: (corpusStats?.bytes ?? 0) + feedBytes,
    );
  }

  Future<StorageStats> storageStats() async {
    final offlineList = await _files.listOffline();
    final favSlugs = await favoriteSlugs();
    final breakdown = await _files.offlineBytesBreakdown();
    final corpus = await _corpus?.stats() ?? (files: 0, bytes: 0);
    final feedBytes = await _files.feedSnapshotBytes();

    var nonFavCount = 0;
    var nonFavBytes = 0;
    for (final item in offlineList) {
      if (!favSlugs.contains(item.slug)) {
        nonFavCount++;
        nonFavBytes += item.sizeBytes;
      }
    }

    return StorageStats(
      offlineArticleCount: offlineList.length,
      nonFavoriteCount: nonFavCount,
      nonFavoriteBytes: nonFavBytes,
      articlesBytes: breakdown.articlesBytes,
      imagesBytes: breakdown.imagesBytes,
      corpusBytes: corpus.bytes,
      corpusFiles: corpus.files,
      feedSnapshotBytes: feedBytes,
    );
  }

  Future<int> offlineBytes() => _files.totalOfflineBytes();

  Future<int> feedSnapshotBytes() => _files.feedSnapshotBytes();
}
