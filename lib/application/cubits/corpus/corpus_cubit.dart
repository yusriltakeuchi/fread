import 'package:fread/application/states/search/search_states.dart';
import 'package:fread/core/cubit/safe_cubit.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/search/search_entities.dart';
import 'package:fread/domain/repositories/corpus/corpus_repository.dart';

class CorpusCubit extends SafeCubit<CorpusState> {
  CorpusCubit(this._repository) : super(const CorpusState.idle(CorpusData()));

  final CorpusRepository _repository;
  int _loadGeneration = 0;
  CancellationToken? _token;

  CorpusData get _data => state.when(
    idle: (data) => data,
    loading: (data) => data,
    loaded: (data) => data,
    empty: (data) => data,
    failure: (_, data) => data,
  );

  Future<void> latest({
    int? days,
    int? limit,
    DateTime? customSince,
    DateTime? customUntil,
    bool refresh = false,
  }) async {
    final gen = ++_loadGeneration;
    _token?.cancel();
    _token = CancellationToken();
    final token = _token!;

    final previous = _data;
    final targetDays = days ?? previous.days;
    final targetLimit = limit ?? previous.limit;
    final since = customSince ??
        (targetDays > 0
            ? DateTime.now().toUtc().subtract(Duration(days: targetDays))
            : null);
    final until = customUntil;

    final rangeChanged =
        previous.days != targetDays ||
        previous.customSince != customSince ||
        previous.customUntil != customUntil;

    emit(
      CorpusState.loading(
        previous.copyWith(
          days: targetDays,
          limit: targetLimit,
          customSince: customSince,
          customUntil: customUntil,
          hits: rangeChanged ? const [] : previous.hits,
          progress: null,
          sitemapsScanned: 0,
        ),
      ),
    );

    final result = await _repository.latest(
      since: since,
      until: until,
      limit: targetLimit,
      refresh: refresh,
      cancel: token,
      onProgress: (progress) {
        if (isClosed || gen != _loadGeneration) return;
        emit(
          CorpusState.loading(
            _data.copyWith(progress: progress, sitemapsScanned: progress.done),
          ),
        );
      },
    );
    if (isClosed || gen != _loadGeneration) return;

    result.fold(
      (failure) => emit(CorpusState.failure(failure, _data)),
      (hits) => emit(
        hits.isEmpty
            ? CorpusState.empty(_data.copyWith(hits: hits, progress: null))
            : CorpusState.loaded(_data.copyWith(hits: hits, progress: null)),
      ),
    );
  }

  Future<void> setDays(int days) => latest(days: days, limit: 40);

  Future<void> setCustomRange(DateTime since, DateTime until) =>
      latest(days: -1, limit: 40, customSince: since, customUntil: until);

  Future<void> loadMore() => latest(
    days: _data.days,
    limit: _data.limit + 40,
    customSince: _data.customSince,
    customUntil: _data.customUntil,
  );

  Future<void> reloadIndex() => latest(
    days: _data.days,
    limit: _data.limit,
    customSince: _data.customSince,
    customUntil: _data.customUntil,
    refresh: true,
  );

  /// Hydrates the top [count] unhydrated hits (`Fetch real titles`, `FR-090`).
  Future<void> hydrateTop({int count = 15}) async {
    final current = _data;
    if (current.isBatchHydrating || current.hits.isEmpty) return;
    final pending = current.hits
        .where((hit) => !current.hydratedCards.containsKey(hit.slug))
        .take(count)
        .toList();
    if (pending.isEmpty) return;

    final gen = ++_loadGeneration;
    _token?.cancel();
    _token = CancellationToken();
    emit(CorpusState.loaded(current.copyWith(isBatchHydrating: true)));

    final result = await _repository.hydrate(
      pending,
      limit: pending.length,
      cancel: _token,
      onProgress: (progress) {
        if (isClosed || gen != _loadGeneration) return;
        emit(
          CorpusState.loaded(
            _data.copyWith(progress: progress, isBatchHydrating: true),
          ),
        );
      },
    );
    if (isClosed || gen != _loadGeneration) return;

    final hydrated = result.valueOrNull ?? const [];
    final merged = {..._data.hydratedCards};
    for (final item in hydrated) {
      merged[item.card.slug] = item.card;
    }
    emit(
      CorpusState.loaded(
        _data.copyWith(
          hydratedCards: merged,
          isBatchHydrating: false,
          progress: null,
        ),
      ),
    );
  }

  Future<ArticleCardEntity?> hydrate(CorpusHitEntity hit) async {
    final cached = _data.hydratedCards[hit.slug];
    if (cached != null) return cached;

    final gen = _loadGeneration;
    emit(CorpusState.loading(_data.copyWith(hydratingSlug: hit.slug)));
    final result = await _repository.hydrate(
      [hit],
      limit: 1,
      onProgress: (progress) {
        if (isClosed || gen != _loadGeneration) return;
        emit(CorpusState.loading(_data.copyWith(progress: progress)));
      },
    );
    final card = result.valueOrNull?.isNotEmpty == true
        ? result.valueOrNull!.first.card
        : null;
    if (isClosed || gen != _loadGeneration) return card;
    final data = _data.copyWith(
      hydratingSlug: null,
      progress: null,
      hydratedCards: card == null
          ? _data.hydratedCards
          : {..._data.hydratedCards, hit.slug: card},
    );
    emit(
      data.hits.isEmpty ? CorpusState.empty(data) : CorpusState.loaded(data),
    );
    return card;
  }

  void cancel() {
    _token?.cancel();
    emit(
      _data.hits.isEmpty
          ? CorpusState.empty(_data.copyWith(isBatchHydrating: false))
          : CorpusState.loaded(_data.copyWith(isBatchHydrating: false)),
    );
  }

  @override
  Future<void> close() {
    _token?.cancel();
    return super.close();
  }
}
