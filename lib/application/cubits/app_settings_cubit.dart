import 'package:fread/application/states/app_states.dart';
import 'package:fread/core/cubit/safe_cubit.dart';
import 'package:fread/domain/entities/settings/settings_entities.dart';
import 'package:fread/domain/repositories/settings_repository.dart';
import 'package:fread/domain/services/mirror_resolver.dart';

class AppSettingsCubit extends SafeCubit<AppSettingsState> {
  AppSettingsCubit({
    required this._repository,
    this._resolver,
  }) : super(const AppSettingsState.initial(AppSettingsEntity()));

  final SettingsRepository _repository;
  final MirrorResolver? _resolver;

  AppSettingsEntity get _settings => state.when(
    initial: (settings) => settings,
    loading: (settings) => settings,
    ready: (settings) => settings,
    failure: (_, settings) => settings,
  );

  Future<void> load() async {
    emit(AppSettingsState.loading(_settings));
    final result = await _repository.load();
    result.fold(
      (failure) =>
          emit(AppSettingsState.failure(failure.displayMessage, _settings)),
      (settings) {
        _applyMirrorSettings(settings);
        emit(AppSettingsState.ready(settings));
      },
    );
  }

  void _applyMirrorSettings(AppSettingsEntity settings) {
    final resolver = _resolver;
    if (resolver == null) return;
    resolver.setPreferred(settings.preferredMirrorId);
    resolver.autoFallback = settings.autoFallback;
  }

  Future<void> updateSettings(AppSettingsEntity settings) async {
    _applyMirrorSettings(settings);
    emit(AppSettingsState.ready(settings));
    final result = await _repository.save(settings);
    result.fold(
      (failure) =>
          emit(AppSettingsState.failure(failure.displayMessage, settings)),
      (_) {},
    );
  }

  Future<void> completeOnboarding() =>
      updateSettings(_settings.copyWith(onboardingDone: true));

  Future<void> setLocale(String localeCode) =>
      updateSettings(_settings.copyWith(localeCode: localeCode));

  Future<void> setAutoFallback(bool enabled) =>
      updateSettings(_settings.copyWith(autoFallback: enabled));

  Future<void> setAutoOpenShared(bool enabled) =>
      updateSettings(_settings.copyWith(autoOpenSharedUrl: enabled));

  Future<void> setCacheBudget(int megabytes) =>
      updateSettings(_settings.copyWith(cacheBudgetMb: megabytes));

  Future<void> setPreferredMirror(String? mirrorId) =>
      updateSettings(_settings.copyWith(preferredMirrorId: mirrorId));
}
