import 'package:fread/application/states/app/app_states.dart';
import 'package:fread/core/cubit/safe_cubit.dart';
import 'package:fread/core/networks/exceptions.dart';
import 'package:fread/core/parsing/url_normalizer.dart';
import 'package:fread/domain/services/mirror_resolver.dart';

class UnlockCubit extends SafeCubit<UnlockState> {
  UnlockCubit({MirrorResolver? resolver})
    : super(const UnlockState.idle()) {
    _resolver = resolver;
  }

  late final MirrorResolver? _resolver;
  String? _lastTarget;

  String? get lastTarget => _lastTarget;

  /// Validates the input (rejecting non-Medium hosts per `FEATURES.md §3`),
  /// computes the mirror URL, and returns the navigation target or `null`.
  String? validate(String raw) {
    emit(const UnlockState.loading());
    try {
      final target = UrlNormalizer.normalizeTarget(
        raw,
        requireMediumHost: true,
      );
      final mirrorUrl =
          _resolver?.resolve(target) ?? UrlNormalizer.mirrorPath(target);
      _lastTarget = target;
      emit(UnlockState.valid(target, mirrorUrl: mirrorUrl));
      return target;
    } on InvalidTargetException catch (error) {
      emit(UnlockState.error(error.message));
      return null;
    }
  }

  String? convert(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    emit(const UnlockState.loading());
    try {
      final url = UrlNormalizer.toMirror(raw, requireMediumHost: true);
      _lastTarget = url;
      emit(UnlockState.valid(url, mirrorUrl: url));
      return url;
    } on InvalidTargetException catch (error) {
      emit(UnlockState.error(error.message));
      return null;
    }
  }

  void clearError() => emit(const UnlockState.idle());
}
