// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_entities.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReaderPreferencesEntity _$ReaderPreferencesEntityFromJson(
  Map<String, dynamic> json,
) => _ReaderPreferencesEntity(
  themeMode:
      $enumDecodeNullable(
        _$ReaderThemeModeEnumMap,
        json['theme_mode'],
        unknownValue: ReaderThemeMode.system,
      ) ??
      ReaderThemeMode.system,
  fontFamily:
      $enumDecodeNullable(
        _$ReaderFontFamilyEnumMap,
        json['font_family'],
        unknownValue: ReaderFontFamily.sans,
      ) ??
      ReaderFontFamily.sans,
  fontSize: (json['font_size'] as num?)?.toDouble() ?? 17.0,
  lineHeight: (json['line_height'] as num?)?.toDouble() ?? 1.6,
  textAlign:
      $enumDecodeNullable(
        _$ReaderTextAlignEnumMap,
        json['text_align'],
        unknownValue: ReaderTextAlign.start,
      ) ??
      ReaderTextAlign.start,
  showProgress: json['show_progress'] as bool? ?? true,
);

Map<String, dynamic> _$ReaderPreferencesEntityToJson(
  _ReaderPreferencesEntity instance,
) => <String, dynamic>{
  'theme_mode': _$ReaderThemeModeEnumMap[instance.themeMode]!,
  'font_family': _$ReaderFontFamilyEnumMap[instance.fontFamily]!,
  'font_size': instance.fontSize,
  'line_height': instance.lineHeight,
  'text_align': _$ReaderTextAlignEnumMap[instance.textAlign]!,
  'show_progress': instance.showProgress,
};

const _$ReaderThemeModeEnumMap = {
  ReaderThemeMode.system: 'system',
  ReaderThemeMode.light: 'light',
  ReaderThemeMode.dark: 'dark',
  ReaderThemeMode.sepia: 'sepia',
  ReaderThemeMode.oled: 'oled',
};

const _$ReaderFontFamilyEnumMap = {
  ReaderFontFamily.sans: 'sans',
  ReaderFontFamily.grotesk: 'grotesk',
  ReaderFontFamily.mono: 'mono',
  ReaderFontFamily.serif: 'serif',
};

const _$ReaderTextAlignEnumMap = {
  ReaderTextAlign.start: 'start',
  ReaderTextAlign.justify: 'justify',
};

_AppSettingsEntity _$AppSettingsEntityFromJson(Map<String, dynamic> json) =>
    _AppSettingsEntity(
      localeCode: json['locale_code'] as String? ?? 'system',
      preferredMirrorId: json['preferred_mirror_id'] as String?,
      autoFallback: json['auto_fallback'] as bool? ?? true,
      onboardingDone: json['onboarding_done'] as bool? ?? false,
      autoOpenSharedUrl: json['auto_open_shared_url'] as bool? ?? true,
      cacheBudgetMb: (json['cache_budget_mb'] as num?)?.toInt() ?? 250,
      lastSharedUrl: json['last_shared_url'] as String?,
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$AppSettingsEntityToJson(_AppSettingsEntity instance) =>
    <String, dynamic>{
      'locale_code': instance.localeCode,
      'preferred_mirror_id': ?instance.preferredMirrorId,
      'auto_fallback': instance.autoFallback,
      'onboarding_done': instance.onboardingDone,
      'auto_open_shared_url': instance.autoOpenSharedUrl,
      'cache_budget_mb': instance.cacheBudgetMb,
      'last_shared_url': ?instance.lastSharedUrl,
      'updated_at': ?instance.updatedAt?.toIso8601String(),
    };
