import 'package:dartz/dartz.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/domain/entities/settings/settings_entities.dart';

abstract interface class SettingsRepository {
  FutureResult<AppSettingsEntity> load();

  FutureResult<Unit> save(AppSettingsEntity settings);

  FutureResult<ReaderPreferencesEntity> loadReader();

  FutureResult<Unit> saveReader(ReaderPreferencesEntity prefs);
}
