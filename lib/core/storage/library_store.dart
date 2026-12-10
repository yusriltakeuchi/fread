import 'package:fread/core/storage/app_preferences.dart';
import 'package:fread/core/storage/article_file_store.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/library/library_entities.dart';

class LibraryStore {
  LibraryStore({required this._prefs, required this._files});

  final AppPreferences _prefs;
  final ArticleFileStore _files;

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
      (await favorites()).map((favorite) => favorite.card.slug).toSet();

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

  Future<int> offlineBytes() => _files.totalOfflineBytes();

  Future<int> feedSnapshotBytes() => _files.feedSnapshotBytes();
}
