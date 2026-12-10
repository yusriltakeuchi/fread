import 'package:fread/application/states/app/app_states.dart';
import 'package:fread/core/cubit/safe_cubit.dart';
import 'package:fread/domain/entities/settings/settings_entities.dart';
import 'package:fread/domain/repositories/library/library_repository.dart';
import 'package:fread/domain/repositories/settings/settings_repository.dart';
import 'package:fread/domain/services/mirror_resolver.dart';

class AppSettingsCubit extends SafeCubit<AppSettingsState> {
  AppSettingsCubit({
    required this._repository,
    this._resolver,
    this._library,
  }) : super(const AppSettingsState.initial(AppSettingsEntity()));

  final SettingsRepository _repository;
  final MirrorResolver? _resolver;
  final LibraryRepository? _library;
  int _loadGeneration = 0;

  AppSettingsEntity get _settings => state.when(
    initial: (settings) => settings,
    loading: (settings) => settings,
    ready: (settings) => settings,
    failure: (_, settings) => settings,
  );

  Future<void> load() async {
    final gen = ++_loadGeneration;
    emit(AppSettingsState.loading(_settings));
    final result = await _repository.load();
    if (isClosed || gen != _loadGeneration) return;
    result.fold(
      (failure) =>
          emit(AppSettingsState.failure(failure.displayMessage, _settings)),
      (settings) {
        _applyMirrorSettings(settings);
        emit(AppSettingsState.ready(settings));
      },
    );
  }

  void syncExternal(AppSettingsEntity settings) {
    _applyMirrorSettings(settings);
    emit(AppSettingsState.ready(settings));
  }

  void _applyMirrorSettings(AppSettingsEntity settings) {
    final resolver = _resolver;
    if (resolver == null) return;
    resolver.setPreferred(settings.preferredMirrorId);
    resolver.autoFallback = settings.autoFallback;
  }

  Future<void> updateSettings(AppSettingsEntity settings) async {
    final sanitized = settings.copyWith(
      cacheBudgetMb: settings.cacheBudgetMb.clamp(100, 1000),
      updatedAt: DateTime.now().toUtc(),
    );
    _applyMirrorSettings(sanitized);
    emit(AppSettingsState.ready(sanitized));
    final result = await _repository.save(sanitized);
    if (isClosed) return;
    result.fold(
      (failure) =>
          emit(AppSettingsState.failure(failure.displayMessage, sanitized)),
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

  Future<void> setCacheBudget(int megabytes) async {
    final clamped = megabytes.clamp(100, 1000);
    await updateSettings(_settings.copyWith(cacheBudgetMb: clamped));
    await _library?.evictToBudget(clamped);
  }

  Future<void> setPreferredMirror(String? mirrorId) =>
      updateSettings(_settings.copyWith(preferredMirrorId: mirrorId));
}
