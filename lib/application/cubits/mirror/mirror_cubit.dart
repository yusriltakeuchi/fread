import 'package:fread/application/states/library/library_states.dart';
import 'package:fread/core/cubit/safe_cubit.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/domain/entities/settings/settings_entities.dart';
import 'package:fread/domain/repositories/mirror/mirror_repository.dart';
import 'package:fread/domain/repositories/settings/settings_repository.dart';
import 'package:fread/domain/services/mirror_resolver.dart';

class MirrorCubit extends SafeCubit<MirrorState> {
  MirrorCubit({
    required this._mirrors,
    required this._settings,
    MirrorResolver? resolver,
    this.onSettingsUpdated,
  }) : super(const MirrorState.initial(MirrorData())) {
    _resolver = resolver;
  }

  final MirrorRepository _mirrors;
  final SettingsRepository _settings;
  late final MirrorResolver? _resolver;
  final void Function(AppSettingsEntity settings)? onSettingsUpdated;

  int _loadGeneration = 0;
  CancellationToken? _probeToken;

  MirrorData get _data => state.when(
    initial: (data) => data,
    loading: (data) => data,
    ready: (data) => data,
    failure: (_, data) => data,
  );

  void _update(MirrorData data) {
    state.maybeWhen(
      initial: (_) => emit(MirrorState.initial(data)),
      loading: (_) => emit(MirrorState.loading(data)),
      ready: (_) => emit(MirrorState.ready(data)),
      failure: (failure, _) => emit(MirrorState.failure(failure, data)),
      orElse: () => emit(MirrorState.ready(data)),
    );
  }

  Future<void> load() async {
    final gen = ++_loadGeneration;
    emit(MirrorState.loading(_data));
    final health = await _mirrors.health();
    final settings = await _settings.load();
    if (isClosed || gen != _loadGeneration) return;
    emit(
      MirrorState.ready(
        _data.copyWith(
          health: health,
          preferredId: settings.valueOrNull?.preferredMirrorId,
          autoFallback: settings.valueOrNull?.autoFallback ?? true,
        ),
      ),
    );
  }

  Future<void> testAll() async {
    final gen = ++_loadGeneration;
    _probeToken?.cancel();
    _probeToken = CancellationToken();
    emit(MirrorState.loading(_data.copyWith(testingAll: true, testingId: null)));
    final result = await _mirrors.probeAll(cancel: _probeToken);
    if (isClosed || gen != _loadGeneration) return;
    result.fold(
      (failure) =>
          emit(MirrorState.failure(failure, _data.copyWith(testingAll: false))),
      (health) => emit(
        MirrorState.ready(_data.copyWith(health: health, testingAll: false)),
      ),
    );
  }

  Future<void> testOne(String mirrorId) async {
    final gen = ++_loadGeneration;
    _probeToken?.cancel();
    _probeToken = CancellationToken();
    emit(MirrorState.loading(_data.copyWith(testingId: mirrorId)));
    final result = await _mirrors.probe(mirrorId, cancel: _probeToken);
    if (isClosed || gen != _loadGeneration) return;
    final failure = result.failureOrNull;
    if (failure != null) {
      emit(MirrorState.failure(failure, _data.copyWith(testingId: null)));
      return;
    }
    final updatedHealth = await _mirrors.health();
    if (isClosed || gen != _loadGeneration) return;
    emit(
      MirrorState.ready(
        _data.copyWith(testingId: null, health: updatedHealth),
      ),
    );
  }

  void cancelProbe() {
    _probeToken?.cancel();
    emit(
      MirrorState.ready(_data.copyWith(testingAll: false, testingId: null)),
    );
  }

  Future<void> setPreferred(String? mirrorId) async {
    await _mirrors.setPreferred(mirrorId);
    _resolver?.setPreferred(mirrorId);
    final settings = await _settings.load();
    final current = settings.valueOrNull;
    if (current != null) {
      final updated = current.copyWith(preferredMirrorId: mirrorId);
      await _settings.save(updated);
      onSettingsUpdated?.call(updated);
    }
    _update(_data.copyWith(preferredId: mirrorId));
  }

  Future<void> setAutoFallback(bool enabled) async {
    _resolver?.autoFallback = enabled;
    final settings = await _settings.load();
    final current = settings.valueOrNull;
    if (current != null) {
      final updated = current.copyWith(autoFallback: enabled);
      await _settings.save(updated);
      onSettingsUpdated?.call(updated);
    }
    _update(_data.copyWith(autoFallback: enabled));
  }

  Future<void> resetHealth([String? mirrorId]) async {
    final result = await _mirrors.resetHealth(mirrorId);
    if (isClosed) return;
    final failure = result.failureOrNull;
    if (failure != null) {
      emit(MirrorState.failure(failure, _data));
      return;
    }
    final updatedHealth = await _mirrors.health();
    if (isClosed) return;
    _update(_data.copyWith(health: updatedHealth));
  }

  @override
  Future<void> close() {
    _probeToken?.cancel();
    return super.close();
  }
}
