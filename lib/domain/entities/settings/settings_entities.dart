import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fread/domain/enums/app_enums.dart';

part 'settings_entities.freezed.dart';
part 'settings_entities.g.dart';

@freezed
abstract class ReaderPreferencesEntity with _$ReaderPreferencesEntity {
  const ReaderPreferencesEntity._();

  const factory ReaderPreferencesEntity({
    @JsonKey(unknownEnumValue: ReaderThemeMode.system)
    @Default(ReaderThemeMode.system)
    ReaderThemeMode themeMode,
    @JsonKey(unknownEnumValue: ReaderFontFamily.sans)
    @Default(ReaderFontFamily.sans)
    ReaderFontFamily fontFamily,
    @Default(17.0) double fontSize,
    @Default(1.6) double lineHeight,
    @JsonKey(unknownEnumValue: ReaderTextAlign.start)
    @Default(ReaderTextAlign.start)
    ReaderTextAlign textAlign,
    @Default(true) bool showProgress,
  }) = _ReaderPreferencesEntity;

  factory ReaderPreferencesEntity.fromJson(Map<String, dynamic> json) =>
      sanitize(_$ReaderPreferencesEntityFromJson(json));

  static const double minFontSize = 12;
  static const double maxFontSize = 28;
  static const double fontSizeStep = 1;
  static const int fontSizeDivisions = 16;
  static const List<double> lineHeights = [1.4, 1.6, 1.8];

  static double clampFontSize(double value) =>
      value.clamp(minFontSize, maxFontSize);

  static ReaderPreferencesEntity sanitize(ReaderPreferencesEntity prefs) {
    final lineHeight = lineHeights.contains(prefs.lineHeight)
        ? prefs.lineHeight
        : 1.6;
    return prefs.copyWith(
      fontSize: clampFontSize(prefs.fontSize),
      lineHeight: lineHeight,
    );
  }
}

@freezed
abstract class AppSettingsEntity with _$AppSettingsEntity {
  const factory AppSettingsEntity({
    @Default('system') String localeCode,
    String? preferredMirrorId,
    @Default(true) bool autoFallback,
    @Default(false) bool onboardingDone,
    @Default(true) bool autoOpenSharedUrl,
    @Default(250) int cacheBudgetMb,
    String? lastSharedUrl,
    DateTime? updatedAt,
  }) = _AppSettingsEntity;

  factory AppSettingsEntity.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsEntityFromJson(json);
}
