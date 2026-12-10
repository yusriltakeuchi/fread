import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fread/core/networks/failure.dart';
import 'package:fread/domain/entities/library/download_models.dart';
import 'package:fread/domain/entities/library/library_entities.dart';
import 'package:fread/domain/entities/mirror/mirror_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';

part 'library_states.freezed.dart';

@freezed
abstract class LibraryData with _$LibraryData {
  const factory LibraryData({
    @Default(LibraryTab.favorites) LibraryTab tab,
    @Default(<FavoriteEntity>[]) List<FavoriteEntity> favorites,
    @Default(<OfflineArticleEntity>[]) List<OfflineArticleEntity> offline,
    @Default(<HistoryEntryEntity>[]) List<HistoryEntryEntity> history,
    @Default(SortOrder.recentlySaved) SortOrder sortOrder,
    @Default(HistoryFilter.all) HistoryFilter historyFilter,
    @Default(0) int activeDownloads,
    @Default(StorageStats()) StorageStats storageStats,
    String? busySlug,
  }) = _LibraryData;

  const LibraryData._();

  int get favoriteCount => favorites.length;
  int get offlineCount => offline.length;
  int get historyCount => history.length;

  bool isFavorite(String slug) =>
      favorites.any((favorite) => favorite.card.slug == slug);

  List<FavoriteEntity> get sortedFavorites {
    final list = [...favorites];
    switch (sortOrder) {
      case SortOrder.recentlySaved:
        list.sort((a, b) => b.savedAt.compareTo(a.savedAt));
      case SortOrder.recentlyPublished:
        list.sort(
          (a, b) => (b.card.publishedAt ?? b.savedAt).compareTo(
            a.card.publishedAt ?? a.savedAt,
          ),
        );
      case SortOrder.titleAsc:
        list.sort(
          (a, b) =>
              a.card.title.toLowerCase().compareTo(b.card.title.toLowerCase()),
        );
      case SortOrder.readingTimeDesc:
        list.sort((a, b) => b.card.readingTime.compareTo(a.card.readingTime));
    }
    return list;
  }

  List<HistoryEntryEntity> get filteredHistory {
    if (historyFilter == HistoryFilter.all) return history;
    final now = DateTime.now().toUtc();
    final cutoff = historyFilter == HistoryFilter.week
        ? now.subtract(const Duration(days: 7))
        : now.subtract(const Duration(days: 30));
    return history
        .where((entry) => !entry.readAt.toUtc().isBefore(cutoff))
        .toList();
  }
}

@freezed
abstract class LibraryState with _$LibraryState {
  const factory LibraryState.initial(LibraryData data) = LibraryInitial;

  const factory LibraryState.loading(LibraryData data) = LibraryLoading;

  const factory LibraryState.loaded(LibraryData data) = LibraryLoaded;

  const factory LibraryState.empty(LibraryData data) = LibraryEmpty;

  const factory LibraryState.failure(Failure failure, LibraryData data) =
      LibraryFailure;
}

@freezed
abstract class MirrorData with _$MirrorData {
  const factory MirrorData({
    @Default(<MirrorHealthEntity>[]) List<MirrorHealthEntity> health,
    String? preferredId,
    @Default(true) bool autoFallback,
    @Default(false) bool testingAll,
    String? testingId,
  }) = _MirrorData;

  const MirrorData._();

  MirrorHealthEntity? healthFor(String id) {
    for (final item in health) {
      if (item.mirrorId == id) return item;
    }
    return null;
  }

  bool get isBusy => testingAll || testingId != null;
}

@freezed
abstract class MirrorState with _$MirrorState {
  const factory MirrorState.initial(MirrorData data) = MirrorInitial;

  const factory MirrorState.loading(MirrorData data) = MirrorLoading;

  const factory MirrorState.ready(MirrorData data) = MirrorReady;

  const factory MirrorState.failure(Failure failure, MirrorData data) =
      MirrorFailure;
}
