import 'package:fread/application/states/feed/feed_states.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/cubit/safe_cubit.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/repositories/feed/feed_repository.dart';

class FeedCubit extends SafeCubit<FeedState> {
  FeedCubit(this._repository) : super(const FeedState.initial());

  final FeedRepository _repository;
  int _loadGeneration = 0;

  FeedData get _data => state.when(
    initial: () => const FeedData(),
    loading: (data) => data,
    loaded: (data) => data,
    empty: (data) => data,
    offline: (data, _) => data,
    failure: (_, data) => data,
  );

  Future<void> load({bool refresh = false}) async {
    final gen = ++_loadGeneration;
    final previous = _data;
    emit(FeedState.loading(previous.copyWith(usingCache: false)));
    final result = await _repository.loadView(
      filter: previous.filter,
      refresh: refresh,
    );
    if (isClosed || gen != _loadGeneration) return;

    await result.fold(
      (failure) async {
        final cached = await _repository.readCachedSnapshot();
        if (isClosed || gen != _loadGeneration) return;
        await cached.fold(
          (_) async => emit(FeedState.failure(failure, previous)),
          (snapshot) async {
            final cards = snapshot.cardsFor(previous.filter);
            final page = _firstPage(cards);
            final data = previous.copyWith(
              cards: page,
              page: 1,
              hasNext: cards.length > Endpoint.feedPerPage,
              unlockedCount: snapshot.unlockedCount,
              fetchedAt: snapshot.fetchedAt,
              isStale: true,
              usingCache: true,
              isLoadingMore: false,
              isFeedEmpty: snapshot.isEmpty,
              backendError: snapshot.backendError,
              filterCounts: snapshot.filterCounts(),
            );
            emit(FeedState.offline(data, failure));
          },
        );
      },
      (view) async {
        final data = previous.copyWith(
          cards: view.cards,
          page: view.page,
          hasNext: view.hasNext,
          unlockedCount: view.unlockedCount,
          fetchedAt: view.fetchedAt,
          isStale: view.isStale,
          usingCache: false,
          isLoadingMore: false,
          isFeedEmpty: view.isEmpty,
          backendError: view.backendError,
          filterCounts: view.filterCounts,
        );
        emit(
          data.cards.isEmpty ? FeedState.empty(data) : FeedState.loaded(data),
        );
      },
    );
  }

  List<ArticleCardEntity> _firstPage(List<ArticleCardEntity> cards) {
    if (cards.length <= Endpoint.feedPerPage) return cards;
    return cards.sublist(0, Endpoint.feedPerPage);
  }

  Future<void> setFilter(FeedFilter filter) async {
    if (filter == _data.filter) return;
    emit(FeedState.loading(_data.copyWith(filter: filter, page: 1)));
    await load();
  }

  Future<void> refresh() => load(refresh: true);

  Future<void> loadMore() async {
    final data = _data;
    if (!data.hasNext || data.isLoadingMore || data.usingCache) return;
    final gen = _loadGeneration;
    emit(FeedState.loaded(data.copyWith(isLoadingMore: true)));
    final nextPage = data.page + 1;
    final result = await _repository.loadPage(
      filter: data.filter,
      page: nextPage,
    );
    if (isClosed || gen != _loadGeneration) return;
    result.fold(
      (_) => emit(FeedState.loaded(data.copyWith(isLoadingMore: false))),
      (view) => emit(
        FeedState.loaded(
          data.copyWith(
            cards: [...data.cards, ...view.cards],
            page: view.page,
            hasNext: view.hasNext,
            isLoadingMore: false,
          ),
        ),
      ),
    );
  }
}
