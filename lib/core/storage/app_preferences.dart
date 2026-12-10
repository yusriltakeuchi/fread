import 'dart:async';
import 'dart:convert';

import 'package:fread/core/constant/mirror_catalog.dart';
import 'package:fread/core/utils/log_utils.dart';
import 'package:fread/domain/entities/library/library_entities.dart';
import 'package:fread/domain/entities/mirror/mirror_entities.dart';
import 'package:fread/domain/entities/settings/settings_entities.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract final class PrefsKeys {
  static const settings = 'fread.settings.v1';
  static const reader = 'fread.reader.v1';
  static const favorites = 'fread.favorites.v1';
  static const history = 'fread.history.v1';
  static const mirrorHealth = 'fread.mirrorHealth.v1';
  static const searchHistory = 'fread.searchHistory.v1';
  static const lastSharedUrl = 'fread.lastSharedUrl.v1';
  static const onboarding = 'fread.onboarding.v1';
  static const migration = 'fread.migration.v1';
}

class AppPreferences {
  AppPreferences(this._prefs);

  final SharedPreferences _prefs;

  static Future<AppPreferences> create() async =>
      AppPreferences(await SharedPreferences.getInstance());

  // -- settings --------------------------------------------------------
  AppSettingsEntity readSettings() {
    var entity = _readJson(
      PrefsKeys.settings,
      AppSettingsEntity.fromJson,
      const AppSettingsEntity(),
    );
    final onboardingFlag = _prefs.getBool(PrefsKeys.onboarding);
    if (onboardingFlag != null && entity.onboardingDone != onboardingFlag) {
      entity = entity.copyWith(onboardingDone: onboardingFlag);
    }
    final preferred = entity.preferredMirrorId;
    if (preferred != null && preferred.isNotEmpty) {
      final matched = MirrorCatalog.byId(MirrorCatalog.defaults(), preferred);
      if (matched == null) {
        AppLog.w('Unknown preferredMirrorId "$preferred"; falling back to Auto.');
        entity = entity.copyWith(preferredMirrorId: null);
      } else if (matched.id != preferred) {
        entity = entity.copyWith(preferredMirrorId: matched.id);
      }
    }
    final clampedBudget = entity.cacheBudgetMb.clamp(100, 1000);
    if (clampedBudget != entity.cacheBudgetMb) {
      entity = entity.copyWith(cacheBudgetMb: clampedBudget);
    }
    return entity;
  }

  Future<void> writeSettings(AppSettingsEntity settings) async {
    final sanitized = settings.copyWith(
      cacheBudgetMb: settings.cacheBudgetMb.clamp(100, 1000),
    );
    await _writeJson(PrefsKeys.settings, sanitized.toJson());
    await _prefs.setBool(PrefsKeys.onboarding, sanitized.onboardingDone);
  }

  ReaderPreferencesEntity readReader() => ReaderPreferencesEntity.sanitize(
    _readJson(
      PrefsKeys.reader,
      ReaderPreferencesEntity.fromJson,
      const ReaderPreferencesEntity(),
    ),
  );

  Future<void> writeReader(ReaderPreferencesEntity prefs) => _writeJson(
    PrefsKeys.reader,
    ReaderPreferencesEntity.sanitize(prefs).toJson(),
  );

  // -- library ---------------------------------------------------------
  List<FavoriteEntity> readFavorites() =>
      _readList(PrefsKeys.favorites, FavoriteEntity.fromJson);

  Future<void> writeFavorites(List<FavoriteEntity> favorites) => _writeList(
    PrefsKeys.favorites,
    favorites.map((e) => e.toJson()).toList(),
  );

  List<HistoryEntryEntity> readHistory() =>
      _readList(PrefsKeys.history, HistoryEntryEntity.fromJson);

  Future<void> writeHistory(List<HistoryEntryEntity> history) =>
      _writeList(PrefsKeys.history, history.map((e) => e.toJson()).toList());

  // -- mirrors ---------------------------------------------------------
  Map<String, MirrorHealthEntity> readMirrorHealth() {
    final raw = _prefs.getString(PrefsKeys.mirrorHealth);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return {};
      final catalog = MirrorCatalog.defaults();
      final result = <String, MirrorHealthEntity>{};
      decoded.forEach((key, value) {
        if (value is Map) {
          final parsed = MirrorHealthEntity.fromJson(
            value.map((k, v) => MapEntry('$k', v)),
          );
          final canonical = MirrorCatalog.byId(catalog, '$key')?.id ?? '$key';
          result[canonical] = parsed.copyWith(mirrorId: canonical);
        }
      });
      return result;
    } catch (error) {
      AppLog.w('Corrupt mirror health prefs', error);
      unawaited(_prefs.remove(PrefsKeys.mirrorHealth));
      return {};
    }
  }

  Future<void> writeMirrorHealth(Map<String, MirrorHealthEntity> health) =>
      _writeJson(
        PrefsKeys.mirrorHealth,
        health.map((key, value) => MapEntry(key, value.toJson())),
      );

  // -- misc ------------------------------------------------------------
  List<String> readSearchHistory() {
    final raw = _prefs.getStringList(PrefsKeys.searchHistory) ?? const [];
    return raw.take(10).toList();
  }

  Future<void> writeSearchHistory(List<String> terms) =>
      _prefs.setStringList(PrefsKeys.searchHistory, terms.take(10).toList());

  String? get lastSharedUrl => _prefs.getString(PrefsKeys.lastSharedUrl);

  Future<void> setLastSharedUrl(String? url) async {
    if (url == null || url.isEmpty) {
      await _prefs.remove(PrefsKeys.lastSharedUrl);
    } else {
      await _prefs.setString(PrefsKeys.lastSharedUrl, url);
    }
  }

  int get migrationVersion => _prefs.getInt(PrefsKeys.migration) ?? 1;

  Future<void> setMigrationVersion(int version) =>
      _prefs.setInt(PrefsKeys.migration, version);

  // -- helpers ---------------------------------------------------------
  T _readJson<T>(
    String key,
    T Function(Map<String, dynamic>) decode,
    T fallback,
  ) {
    final raw = _prefs.getString(key);
    if (raw == null || raw.isEmpty) return fallback;
    try {
      final value = jsonDecode(raw);
      if (value is! Map) return fallback;
      return decode(value.map((k, v) => MapEntry('$k', v)));
    } catch (error) {
      AppLog.w('Corrupt prefs at $key', error);
      unawaited(_prefs.remove(key));
      return fallback;
    }
  }

  List<T> _readList<T>(String key, T Function(Map<String, dynamic>) decode) {
    final raw = _prefs.getString(key);
    if (raw == null || raw.isEmpty) return [];
    try {
      final value = jsonDecode(raw);
      if (value is! List) return [];
      return value
          .whereType<Map>()
          .map((e) => decode(e.map((k, v) => MapEntry('$k', v))))
          .toList();
    } catch (error) {
      AppLog.w('Corrupt list prefs at $key', error);
      unawaited(_prefs.remove(key));
      return [];
    }
  }

  Future<void> _writeJson(String key, Object value) =>
      _prefs.setString(key, jsonEncode(value));

  Future<void> _writeList(String key, List<Object> value) =>
      _prefs.setString(key, jsonEncode(value));
}
