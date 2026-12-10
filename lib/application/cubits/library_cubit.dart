import 'package:fread/application/states/library_states.dart';
import 'package:fread/core/cubit/safe_cubit.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/repositories/library_repository.dart';

class LibraryCubit extends SafeCubit<LibraryState> {
  LibraryCubit(this._repository)
    : super(const LibraryState.initial(LibraryData()));

  final LibraryRepository _repository;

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
    final previous = _data;
    if (state.maybeWhen(initial: (_) => true, orElse: () => false)) {
      emit(LibraryState.loading(previous));
    }
    final favorites = await _repository.favorites();
    final offline = await _repository.offline();
    final history = await _repository.history();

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
    final data = _data.copyWith(
      favorites: favoriteList,
      offline: offlineList,
      history: historyList,
      busySlug: null,
    );
    final empty =
        favoriteList.isEmpty && offlineList.isEmpty && historyList.isEmpty;
    emit(empty ? LibraryState.empty(data) : LibraryState.loaded(data));
  }

  void setTab(LibraryTab tab) => _update(_data.copyWith(tab: tab));

  void setSortOrder(SortOrder order) =>
      _update(_data.copyWith(sortOrder: order));

  Future<void> toggleFavorite(ArticleCardEntity card) async {
    final result = await _repository.toggleFavorite(card);
    result.fold(
      (failure) => emit(LibraryState.failure(failure, _data)),
      (_) => load(),
    );
  }

  Future<void> removeFavorite(ArticleCardEntity card) async {
    if (_data.isFavorite(card.slug)) {
      await toggleFavorite(card);
    }
  }

  Future<void> removeOffline(String slug) async {
    emit(LibraryState.loading(_data.copyWith(busySlug: slug)));
    final result = await _repository.deleteOffline(slug);
    result.fold(
      (failure) => emit(LibraryState.failure(failure, _data)),
      (_) => load(),
    );
  }

  Future<void> clearHistory() async {
    final result = await _repository.clearHistory();
    result.fold(
      (failure) => emit(LibraryState.failure(failure, _data)),
      (_) => load(),
    );
  }

  Future<bool> isFavorite(String slug) => _repository.isFavorite(slug);
}
