import 'package:fread/application/states/library/library_states.dart';
import 'package:fread/core/cubit/safe_cubit.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/library/download_models.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/repositories/library/library_repository.dart';

class LibraryCubit extends SafeCubit<LibraryState> {
  LibraryCubit(this._repository)
    : super(const LibraryState.initial(LibraryData()));

  final LibraryRepository _repository;
  int _loadGeneration = 0;

  LibraryData get _data => state.when(
    initial: (data) => data,
    loading: (data) => data,
    loaded: (data) => data,
    empty: (data) => data,
    failure: (_, data) => data,
  );

  void _update(LibraryData data) {
    state.maybeWhen(
      initial: (_) => emit(LibraryState.initial(data)),
      loading: (_) => emit(LibraryState.loading(data)),
      loaded: (_) => emit(LibraryState.loaded(data)),
      empty: (_) => emit(LibraryState.empty(data)),
      failure: (failure, _) => emit(LibraryState.failure(failure, data)),
      orElse: () => emit(LibraryState.empty(data)),
    );
  }

  Future<void> load() async {
    final gen = ++_loadGeneration;
    final previous = _data;
    if (state.maybeWhen(initial: (_) => true, orElse: () => false)) {
      emit(LibraryState.loading(previous));
    }
    final favorites = await _repository.favorites();
    final offline = await _repository.offline();
    final history = await _repository.history();
    final stats = await _repository.storageStats();
    if (isClosed || gen != _loadGeneration) return;

    final failure =
        favorites.failureOrNull ??
        offline.failureOrNull ??
        history.failureOrNull;
    if (failure != null) {
      emit(LibraryState.failure(failure, _data));
      return;
    }

    final favoriteList = favorites.valueOrNull ?? const [];
    final offlineList = offline.valueOrNull ?? const [];
    final historyList = history.valueOrNull ?? const [];
    final storageStats = stats.valueOrNull ?? const StorageStats();
    final data = _data.copyWith(
      favorites: favoriteList,
      offline: offlineList,
      history: historyList,
      storageStats: storageStats,
      busySlug: null,
    );
    final empty =
        favoriteList.isEmpty && offlineList.isEmpty && historyList.isEmpty;
    emit(empty ? LibraryState.empty(data) : LibraryState.loaded(data));
  }

  void setTab(LibraryTab tab) => _update(_data.copyWith(tab: tab));

  void setSortOrder(SortOrder order) =>
      _update(_data.copyWith(sortOrder: order));

  void setHistoryFilter(HistoryFilter filter) =>
      _update(_data.copyWith(historyFilter: filter));

  void setDownloadActive(bool active) {
    final next = active
        ? _data.activeDownloads + 1
        : (_data.activeDownloads - 1).clamp(0, 999);
    _update(_data.copyWith(activeDownloads: next));
  }

  Future<void> toggleFavorite(ArticleCardEntity card) async {
    final result = await _repository.toggleFavorite(card);
    if (isClosed) return;
    result.fold(
      (failure) => emit(LibraryState.failure(failure, _data)),
      (_) => load(),
    );
  }

  Future<void> removeFavorite(
    ArticleCardEntity card, {
    bool alsoDeleteOffline = false,
  }) async {
    if (_data.isFavorite(card.slug)) {
      await _repository.toggleFavorite(card);
    }
    if (alsoDeleteOffline) {
      await _repository.deleteOffline(card.slug);
    }
    await load();
  }

  Future<void> removeOffline(String slug) async {
    emit(LibraryState.loading(_data.copyWith(busySlug: slug)));
    final result = await _repository.deleteOffline(slug);
    if (isClosed) return;
    result.fold(
      (failure) => emit(LibraryState.failure(failure, _data)),
      (_) => load(),
    );
  }

  Future<void> deleteAllOffline() async {
    emit(LibraryState.loading(_data));
    final result = await _repository.deleteAllOffline();
    if (isClosed) return;
    result.fold(
      (failure) => emit(LibraryState.failure(failure, _data)),
      (_) => load(),
    );
  }

  Future<void> deleteNonFavorites() async {
    emit(LibraryState.loading(_data));
    final result = await _repository.deleteNonFavorites();
    if (isClosed) return;
    result.fold(
      (failure) => emit(LibraryState.failure(failure, _data)),
      (_) => load(),
    );
  }

  Future<void> clearCorpusCache() async {
    emit(LibraryState.loading(_data));
    final result = await _repository.clearCorpusCache();
    if (isClosed) return;
    result.fold(
      (failure) => emit(LibraryState.failure(failure, _data)),
      (_) => load(),
    );
  }

  Future<void> clearFeedSnapshot() async {
    emit(LibraryState.loading(_data));
    final result = await _repository.clearFeedSnapshot();
    if (isClosed) return;
    result.fold(
      (failure) => emit(LibraryState.failure(failure, _data)),
      (_) => load(),
    );
  }

  Future<int> evictToBudget(int budgetMb) async {
    final result = await _repository.evictToBudget(budgetMb);
    final evicted = result.valueOrNull ?? 0;
    if (evicted > 0) await load();
    return evicted;
  }

  Future<void> clearHistory() async {
    final result = await _repository.clearHistory();
    if (isClosed) return;
    result.fold(
      (failure) => emit(LibraryState.failure(failure, _data)),
      (_) => load(),
    );
  }

  Future<bool> isFavorite(String slug) => _repository.isFavorite(slug);
}
