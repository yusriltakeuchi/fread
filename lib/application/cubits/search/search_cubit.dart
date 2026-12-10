import 'dart:async';

import 'package:fread/application/states/search/search_states.dart';
import 'package:fread/config/app_config.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/cubit/safe_cubit.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/storage/app_preferences.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/core/utils/worker_pool.dart';
import 'package:fread/domain/entities/search/search_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/repositories/corpus/corpus_repository.dart';
import 'package:fread/domain/repositories/search/search_repository.dart';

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
  final ProgressThrottler _progressThrottler = ProgressThrottler(
    interval: AppConfig.progressEmitInterval,
  );

  CancellationToken? _token;
  Timer? _quickDebounce;
  int _loadGeneration = 0;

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

  void setQuery(String query) {
    _update(_data.copyWith(query: query));
    if (query.trim().isEmpty) {
      _quickDebounce?.cancel();
      _token?.cancel();
      emit(
        SearchState.idle(
          _data.copyWith(
            query: query,
            results: const [],
            progress: null,
            isPartial: false,
          ),
        ),
      );
      return;
    }
    if (_data.mode == SearchMode.quick) {
      _quickDebounce?.cancel();
      _quickDebounce = Timer(AppConfig.searchDebounce, () {
        if (!isClosed) quickSearch();
      });
    }
  }

  void setCorpusDays(int days) => _update(
    _data.copyWith(corpusDays: days, customSince: null, customUntil: null),
  );

  void setCustomRange(DateTime? since, DateTime? until) => _update(
    _data.copyWith(corpusDays: -1, customSince: since, customUntil: until),
  );

  void setDeepLimit(int limit) =>
      _update(_data.copyWith(deepLimit: limit.clamp(10, Endpoint.deepLimit)));

  Future<int?> reloadIndex() async {
    final result = await _corpus.index(refresh: true);
    return result.valueOrNull?.length;
  }

  Future<int?> estimateCorpusDays() async {
    final result = await _corpus.index(refresh: false);
    return result.valueOrNull?.length;
  }

  Future<void> quickSearch() async {
    if (_data.mode != SearchMode.quick) return;
    if (_data.query.trim().isEmpty) {
      emit(SearchState.idle(_data.copyWith(results: const [], progress: null)));
      return;
    }
    await _run(SearchMode.quick, recordHistory: false);
  }

  Future<void> submit({bool refreshIndex = false}) async {
    if (_data.query.trim().isEmpty) return;
    await _run(_data.mode, refreshIndex: refreshIndex, recordHistory: true);
  }

  void recordCurrentQuery() {
    final query = _data.query.trim();
    if (query.length >= 2) _remember(query);
  }

  Future<void> _run(
    SearchMode mode, {
    bool refreshIndex = false,
    bool recordHistory = true,
  }) async {
    final gen = ++_loadGeneration;
    _quickDebounce?.cancel();
    _token?.cancel();
    _token = CancellationToken();
    final token = _token!;
    _progressThrottler.reset();

    final current = _data;
    final query = current.query.trim();
    emit(
      SearchState.running(
        current.copyWith(results: const [], progress: null, isPartial: false),
      ),
    );

    final DateTime? since;
    final DateTime? until;
    if (mode == SearchMode.corpus) {
      if (current.customSince != null || current.customUntil != null) {
        since = current.customSince?.toUtc();
        until = current.customUntil?.toUtc();
      } else if (current.corpusDays > 0) {
        since = DateTime.now().toUtc().subtract(
          Duration(days: current.corpusDays),
        );
        until = null;
      } else {
        since = null;
        until = null;
      }
    } else {
      since = null;
      until = null;
    }

    final criteria = SearchCriteriaEntity(
      query: query,
      mode: mode,
      since: since,
      until: until,
      deepLimit: current.deepLimit,
      workers: Endpoint.deepWorkers,
      corpusMaxResults: Endpoint.corpusMaxResults,
      hydrateLimit: Endpoint.corpusHydrateLimit,
    );

    final result = switch (mode) {
      SearchMode.quick => await _search.quick(criteria),
      SearchMode.deep => await _search.deep(
        criteria,
        cancel: token,
        onProgress: (p) => _onProgress(p, gen),
      ),
      SearchMode.corpus => await _corpus.scan(
        criteria,
        refreshIndex: refreshIndex,
        cancel: token,
        onProgress: (p) => _onProgress(p, gen),
      ),
    };

    // Generation guard: never let an older cancelled scan clobber a newer one.
    if (isClosed || gen != _loadGeneration) return;
    if (token.isCancelled) {
      final partial = result.valueOrNull ?? _data.results;
      emit(
        SearchState.cancelled(
          _data.copyWith(results: partial, isPartial: true, progress: null),
        ),
      );
      return;
    }

    result.fold((failure) => emit(SearchState.failure(failure, _data)), (
      results,
    ) {
      if (recordHistory && query.length >= 2) {
        _remember(query);
      }
      emit(
        SearchState.completed(
          _data.copyWith(results: results, progress: null, isPartial: false),
        ),
      );
    });
  }

  void _onProgress(SearchProgressEntity progress, int gen) {
    if (isClosed || gen != _loadGeneration) return;
    if (!_progressThrottler.shouldEmit(
      force: progress.total > 0 && progress.done >= progress.total,
    )) {
      return;
    }
    emit(SearchState.running(_data.copyWith(progress: progress)));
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
    _quickDebounce?.cancel();
    _token?.cancel();
    return super.close();
  }
}
