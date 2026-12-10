import 'package:fread/application/states/search_states.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/cubit/safe_cubit.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/storage/app_preferences.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/domain/entities/search/search_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/repositories/corpus_repository.dart';
import 'package:fread/domain/repositories/search_repository.dart';

class SearchCubit extends SafeCubit<SearchState> {
  SearchCubit({
    required this._search,
    required this._corpus,
    required AppPreferences prefs,
  }) : _prefs = prefs,
       super(SearchState.idle(SearchData(history: prefs.readSearchHistory())));

  final SearchRepository _search;
  final CorpusRepository _corpus;
  final AppPreferences _prefs;
  CancellationToken? _token;

  SearchData get _data => state.when(
    idle: (data) => data,
    running: (data) => data,
    completed: (data) => data,
    cancelled: (data) => data,
    failure: (_, data) => data,
  );

  void _update(SearchData data) {
    state.maybeWhen(
      running: (_) => emit(SearchState.running(data)),
      completed: (_) => emit(SearchState.completed(data)),
      cancelled: (_) => emit(SearchState.cancelled(data)),
      failure: (failure, _) => emit(SearchState.failure(failure, data)),
      orElse: () => emit(SearchState.idle(data)),
    );
  }

  void setMode(SearchMode mode) => _update(_data.copyWith(mode: mode));

  void setQuery(String query) => _update(_data.copyWith(query: query));

  void setCorpusDays(int days) => _update(_data.copyWith(corpusDays: days));

  Future<void> quickSearch() async {
    if (_data.mode != SearchMode.quick) return;
    if (_data.query.trim().isEmpty) {
      emit(SearchState.idle(_data.copyWith(results: const [], progress: null)));
      return;
    }
    await _run(SearchMode.quick);
  }

  Future<void> submit() async {
    if (_data.query.trim().isEmpty) return;
    await _run(_data.mode);
  }

  Future<void> _run(SearchMode mode) async {
    _token?.cancel();
    _token = CancellationToken();
    final token = _token!;
    final current = _data;
    final query = current.query.trim();
    emit(
      SearchState.running(
        current.copyWith(results: const [], progress: null, isPartial: false),
      ),
    );

    final since = mode == SearchMode.corpus && current.corpusDays > 0
        ? DateTime.now().toUtc().subtract(Duration(days: current.corpusDays))
        : null;
    final criteria = SearchCriteriaEntity(
      query: query,
      mode: mode,
      since: since,
      deepLimit: Endpoint.deepLimit,
      workers: Endpoint.deepWorkers,
      corpusMaxResults: Endpoint.corpusMaxResults,
      hydrateLimit: Endpoint.corpusHydrateLimit,
    );

    final result = switch (mode) {
      SearchMode.quick => await _search.quick(criteria),
      SearchMode.deep => await _search.deep(
        criteria,
        cancel: token,
        onProgress: _onProgress,
      ),
      SearchMode.corpus => await _corpus.scan(
        criteria,
        cancel: token,
        onProgress: _onProgress,
      ),
    };

    if (isClosed) return;
    if (token.isCancelled) {
      final partial = result.valueOrNull ?? _data.results;
      emit(
        SearchState.cancelled(
          _data.copyWith(results: partial, isPartial: true),
        ),
      );
      return;
    }

    result.fold((failure) => emit(SearchState.failure(failure, _data)), (
      results,
    ) {
      _remember(query);
      emit(
        SearchState.completed(
          _data.copyWith(results: results, progress: null, isPartial: false),
        ),
      );
    });
  }

  void _onProgress(SearchProgressEntity progress) {
    if (isClosed) return;
    final data = _data;
    emit(SearchState.running(data.copyWith(progress: progress)));
  }

  void _remember(String query) {
    final history = [
      query,
      ..._data.history.where((item) => item != query),
    ].take(10).toList();
    _prefs.writeSearchHistory(history);
    _update(_data.copyWith(history: history));
  }

  void cancel() {
    _token?.cancel();
    emit(SearchState.cancelled(_data.copyWith(isPartial: true)));
  }

  Future<void> clearHistory() async {
    await _prefs.writeSearchHistory(const []);
    _update(_data.copyWith(history: const []));
  }

  @override
  Future<void> close() {
    _token?.cancel();
    return super.close();
  }
}
