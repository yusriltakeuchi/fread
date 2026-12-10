import 'package:fread/application/states/app/app_states.dart';
import 'package:fread/core/cubit/safe_cubit.dart';
import 'package:fread/domain/entities/settings/settings_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/repositories/settings/settings_repository.dart';

class ReaderSettingsCubit extends SafeCubit<ReaderSettingsState> {
  ReaderSettingsCubit(this._repository)
    : super(const ReaderSettingsState.initial(ReaderPreferencesEntity()));

  final SettingsRepository _repository;

  ReaderPreferencesEntity get _prefs => state.when(
    initial: (prefs) => prefs,
    ready: (prefs) => prefs,
    failure: (_, prefs) => prefs,
  );

  Future<void> load() async {
    final result = await _repository.loadReader();
    result.fold(
      (failure) =>
          emit(ReaderSettingsState.failure(failure.displayMessage, _prefs)),
      (prefs) => emit(
        ReaderSettingsState.ready(ReaderPreferencesEntity.sanitize(prefs)),
      ),
    );
  }

  Future<void> _save(ReaderPreferencesEntity prefs) async {
    final sanitized = ReaderPreferencesEntity.sanitize(prefs);
    emit(ReaderSettingsState.ready(sanitized));
    await _repository.saveReader(sanitized);
  }

  Future<void> setTheme(ReaderThemeMode mode) =>
      _save(_prefs.copyWith(themeMode: mode));

  Future<void> setFont(ReaderFontFamily family) =>
      _save(_prefs.copyWith(fontFamily: family));

  Future<void> setFontSize(double size) =>
      _save(_prefs.copyWith(fontSize: size));

  Future<void> setLineHeight(double height) =>
      _save(_prefs.copyWith(lineHeight: height));

  Future<void> setTextAlign(ReaderTextAlign align) =>
      _save(_prefs.copyWith(textAlign: align));

  Future<void> setShowProgress(bool show) =>
      _save(_prefs.copyWith(showProgress: show));

  Future<void> reset() => _save(ReaderSettingsDefaults.defaults);
}
