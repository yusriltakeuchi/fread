import 'package:flutter_test/flutter_test.dart';
import 'package:fread/domain/entities/settings/settings_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';

void main() {
  group('ReaderPreferencesEntity', () {
    test('clamps font size to the supported range', () {
      expect(ReaderPreferencesEntity.clampFontSize(4), 12);
      expect(ReaderPreferencesEntity.clampFontSize(30), 28);
      expect(ReaderPreferencesEntity.clampFontSize(18), 18);
    });

    test('sanitize clamps size and falls back to a valid line height', () {
      const prefs = ReaderPreferencesEntity(fontSize: 99, lineHeight: 3.1);
      final safe = ReaderPreferencesEntity.sanitize(prefs);
      expect(safe.fontSize, 28);
      expect(safe.lineHeight, 1.6);
    });

    test('sanitize keeps an allowed line height', () {
      const prefs = ReaderPreferencesEntity(fontSize: 15, lineHeight: 1.8);
      final safe = ReaderPreferencesEntity.sanitize(prefs);
      expect(safe.fontSize, 15);
      expect(safe.lineHeight, 1.8);
    });

    test('sanitize preserves unrelated preferences', () {
      const prefs = ReaderPreferencesEntity(
        fontSize: 12,
        lineHeight: 1.4,
        themeMode: ReaderThemeMode.sepia,
        fontFamily: ReaderFontFamily.serif,
        textAlign: ReaderTextAlign.justify,
        showProgress: false,
      );
      final safe = ReaderPreferencesEntity.sanitize(prefs);
      expect(safe.themeMode, ReaderThemeMode.sepia);
      expect(safe.fontFamily, ReaderFontFamily.serif);
      expect(safe.textAlign, ReaderTextAlign.justify);
      expect(safe.showProgress, false);
    });

    test('fromJson sanitizes out-of-range values and unknown enum names', () {
      final parsed = ReaderPreferencesEntity.fromJson({
        'font_size': 999,
        'line_height': 5.0,
        'theme_mode': 'nonexistent',
        'font_family': 'comic_sans',
        'text_align': 'center',
      });
      expect(parsed.fontSize, 28);
      expect(parsed.lineHeight, 1.6);
      expect(parsed.themeMode, ReaderThemeMode.dark);
      expect(parsed.fontFamily, ReaderFontFamily.sans);
      expect(parsed.textAlign, ReaderTextAlign.start);
    });

    test('default themeMode is dark', () {
      const defaults = ReaderPreferencesEntity();
      expect(defaults.themeMode, ReaderThemeMode.dark);
    });
  });

  group('AppSettingsEntity', () {
    test('defaults match the documented contract', () {
      const settings = AppSettingsEntity();
      expect(settings.localeCode, 'system');
      expect(settings.autoFallback, isTrue);
      expect(settings.onboardingDone, isFalse);
      expect(settings.autoOpenSharedUrl, isTrue);
      expect(settings.cacheBudgetMb, 250);
    });
  });
}
