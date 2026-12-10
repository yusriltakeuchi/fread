import 'package:fread/application/states/library_states.dart';
import 'package:fread/core/cubit/safe_cubit.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/domain/repositories/mirror_repository.dart';
import 'package:fread/domain/repositories/settings_repository.dart';

class MirrorCubit extends SafeCubit<MirrorState> {
  MirrorCubit({
    required this._mirrors,
    required this._settings,
  }) : super(const MirrorState.initial(MirrorData()));

  final MirrorRepository _mirrors;
  final SettingsRepository _settings;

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
    emit(MirrorState.loading(_data));
    final health = await _mirrors.health();
    final settings = await _settings.load();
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
    emit(MirrorState.loading(_data.copyWith(testingAll: true)));
    final result = await _mirrors.probeAll();
    result.fold(
      (failure) =>
          emit(MirrorState.failure(failure, _data.copyWith(testingAll: false))),
      (health) => emit(
        MirrorState.ready(_data.copyWith(health: health, testingAll: false)),
      ),
    );
  }

  Future<void> testOne(String mirrorId) async {
    emit(MirrorState.loading(_data.copyWith(testingId: mirrorId)));
    final result = await _mirrors.probe(mirrorId);
    final failure = result.failureOrNull;
    if (failure != null) {
      emit(MirrorState.failure(failure, _data.copyWith(testingId: null)));
      return;
    }
    emit(
      MirrorState.ready(
        _data.copyWith(testingId: null, health: await _mirrors.health()),
      ),
    );
  }

  Future<void> setPreferred(String? mirrorId) async {
    await _mirrors.setPreferred(mirrorId);
    final settings = await _settings.load();
    if (settings.valueOrNull != null) {
      await _settings.save(
        settings.valueOrNull!.copyWith(preferredMirrorId: mirrorId),
      );
    }
    _update(_data.copyWith(preferredId: mirrorId));
  }

  Future<void> setAutoFallback(bool enabled) async {
    final settings = await _settings.load();
    if (settings.valueOrNull != null) {
      await _settings.save(
        settings.valueOrNull!.copyWith(autoFallback: enabled),
      );
    }
    _update(_data.copyWith(autoFallback: enabled));
  }

  Future<void> resetHealth([String? mirrorId]) async {
    final result = await _mirrors.resetHealth(mirrorId);
    final failure = result.failureOrNull;
    if (failure != null) {
      emit(MirrorState.failure(failure, _data));
      return;
    }
    _update(_data.copyWith(health: await _mirrors.health()));
  }
}
