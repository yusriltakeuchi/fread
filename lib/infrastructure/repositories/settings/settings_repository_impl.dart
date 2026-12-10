import 'package:dartz/dartz.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/storage/app_preferences.dart';
import 'package:fread/domain/entities/settings/settings_entities.dart';
import 'package:fread/domain/repositories/settings/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._prefs);

  final AppPreferences _prefs;

  @override
  FutureResult<AppSettingsEntity> load() async => Right(_prefs.readSettings());

  @override
  FutureResult<Unit> save(AppSettingsEntity settings) async {
    await _prefs.writeSettings(
      settings.copyWith(updatedAt: DateTime.now().toUtc()),
    );
    return const Right(unit);
  }

  @override
  FutureResult<ReaderPreferencesEntity> loadReader() async =>
      Right(_prefs.readReader());

  @override
  FutureResult<Unit> saveReader(ReaderPreferencesEntity prefs) async {
    await _prefs.writeReader(ReaderPreferencesEntity.sanitize(prefs));
    return const Right(unit);
  }
}
