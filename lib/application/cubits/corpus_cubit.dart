import 'package:fread/application/states/search_states.dart';
import 'package:fread/core/cubit/safe_cubit.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/search/search_entities.dart';
import 'package:fread/domain/repositories/corpus_repository.dart';

class CorpusCubit extends SafeCubit<CorpusState> {
  CorpusCubit(this._repository) : super(const CorpusState.idle(CorpusData()));

  final CorpusRepository _repository;

  CorpusData get _data => state.when(
    idle: (data) => data,
    loading: (data) => data,
    loaded: (data) => data,
    empty: (data) => data,
    failure: (_, data) => data,
  );

  Future<void> latest({
    int days = 7,
    int limit = 40,
    bool refresh = false,
  }) async {
    final previous = _data;
    emit(
      CorpusState.loading(
        previous.copyWith(
          days: days,
          hits: previous.days == days ? previous.hits : const [],
        ),
      ),
    );
    final since = days <= 0
        ? null
        : DateTime.now().toUtc().subtract(Duration(days: days));
    final result = await _repository.latest(
      since: since,
      limit: limit,
      onProgress: (progress) {
        if (isClosed) return;
        emit(CorpusState.loading(_data.copyWith(progress: progress)));
      },
    );
    result.fold(
      (failure) => emit(CorpusState.failure(failure, _data)),
      (hits) => emit(
        hits.isEmpty
            ? CorpusState.empty(_data.copyWith(hits: hits))
            : CorpusState.loaded(_data.copyWith(hits: hits)),
      ),
    );
  }

  Future<void> setDays(int days) => latest(days: days);

  Future<ArticleCardEntity?> hydrate(CorpusHitEntity hit) async {
    emit(CorpusState.loading(_data.copyWith(hydratingSlug: hit.slug)));
    final result = await _repository.hydrate(
      [hit],
      limit: 1,
      onProgress: (progress) {
        if (isClosed) return;
        emit(CorpusState.loading(_data.copyWith(progress: progress)));
      },
    );
    final card = result.valueOrNull?.isNotEmpty == true
        ? result.valueOrNull!.first.card
        : null;
    if (isClosed) return card;
    final data = _data.copyWith(
      hydratingSlug: null,
      hydratedCards: card == null
          ? _data.hydratedCards
          : {..._data.hydratedCards, hit.slug: card},
    );
    emit(
      data.hits.isEmpty ? CorpusState.empty(data) : CorpusState.loaded(data),
    );
    return card;
  }
}
