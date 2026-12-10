import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fread/domain/entities/settings/settings_entities.dart';

part 'app_states.freezed.dart';

@freezed
abstract class AppSettingsState with _$AppSettingsState {
  const factory AppSettingsState.initial(AppSettingsEntity settings) =
      AppSettingsInitial;

  const factory AppSettingsState.loading(AppSettingsEntity settings) =
      AppSettingsLoading;

  const factory AppSettingsState.ready(AppSettingsEntity settings) =
      AppSettingsReady;

  const factory AppSettingsState.failure(
    String message,
    AppSettingsEntity settings,
  ) = AppSettingsFailure;
}

@freezed
abstract class ReaderSettingsState with _$ReaderSettingsState {
  const factory ReaderSettingsState.initial(ReaderPreferencesEntity prefs) =
      ReaderSettingsInitial;

  const factory ReaderSettingsState.ready(ReaderPreferencesEntity prefs) =
      ReaderSettingsReady;

  const factory ReaderSettingsState.failure(
    String message,
    ReaderPreferencesEntity prefs,
  ) = ReaderSettingsFailure;
}

@freezed
abstract class UnlockState with _$UnlockState {
  const factory UnlockState.idle() = UnlockIdle;

  const factory UnlockState.loading() = UnlockLoading;

  const factory UnlockState.valid(String target, {String? mirrorUrl}) =
      UnlockValid;

  const factory UnlockState.error(String message) = UnlockError;
}

@freezed
abstract class ShareIntakeState with _$ShareIntakeState {
  const factory ShareIntakeState.none() = ShareIntakeNone;

  const factory ShareIntakeState.pending({
    required String url,
    required String rawText,
  }) = ShareIntakePending;

  const factory ShareIntakeState.invalid({required String rawText}) =
      ShareIntakeInvalid;
}

abstract final class ReaderSettingsDefaults {
  const ReaderSettingsDefaults._();

  static const ReaderPreferencesEntity defaults = ReaderPreferencesEntity();
}
