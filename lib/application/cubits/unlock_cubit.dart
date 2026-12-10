import 'package:fread/application/states/app_states.dart';
import 'package:fread/core/cubit/safe_cubit.dart';
import 'package:fread/core/networks/exceptions.dart';
import 'package:fread/core/parsing/url_normalizer.dart';

class UnlockCubit extends SafeCubit<UnlockState> {
  UnlockCubit() : super(const UnlockState.idle());

  /// Validates the input and returns a navigation target, or `null` on error.
  String? validate(String raw) {
    try {
      final target = UrlNormalizer.normalizeTarget(raw);
      emit(UnlockState.valid(target));
      return target;
    } on InvalidTargetException catch (error) {
      emit(UnlockState.error(error.message));
      return null;
    }
  }

  String? convert(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    try {
      final url = UrlNormalizer.toMirror(raw);
      emit(UnlockState.valid(url));
      return url;
    } on InvalidTargetException catch (error) {
      emit(UnlockState.error(error.message));
      return null;
    }
  }

  void clearError() => emit(const UnlockState.idle());
}
