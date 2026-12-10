import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fread/core/networks/failure.dart';
import 'package:fread/domain/enums/app_enums.dart';

part 'mirror_entities.freezed.dart';
part 'mirror_entities.g.dart';

@freezed
abstract class MirrorSourceEntity with _$MirrorSourceEntity {
  const factory MirrorSourceEntity({
    required String id,
    required String name,
    required String displayUrl,
    required String urlTemplate,
    @Default(<String>[]) List<String> aliases,
    @JsonKey(unknownEnumValue: MirrorKind.native)
    @Default(MirrorKind.native)
    MirrorKind kind,
    @Default(0) int order,
  }) = _MirrorSourceEntity;

  factory MirrorSourceEntity.fromJson(Map<String, dynamic> json) =>
      _$MirrorSourceEntityFromJson(json);
}

@freezed
abstract class MirrorHealthEntity with _$MirrorHealthEntity {
  const MirrorHealthEntity._();

  static const Duration healthyFreshness = Duration(minutes: 10);

  const factory MirrorHealthEntity({
    required String mirrorId,
    @JsonKey(unknownEnumValue: MirrorStatus.unknown)
    @Default(MirrorStatus.unknown)
    MirrorStatus status,
    @Default(0) int consecutiveFailures,
    DateTime? lastSuccessAt,
    DateTime? lastFailureAt,
    int? latencyMs,
    @JsonKey(unknownEnumValue: ErrorCode.unknown) ErrorCode? lastErrorCode,
    String? lastErrorMessage,
  }) = _MirrorHealthEntity;

  factory MirrorHealthEntity.fromJson(Map<String, dynamic> json) =>
      _$MirrorHealthEntityFromJson(json);

  /// Evaluates status with the 10-minute freshness window (`FEATURES.md §4`).
  MirrorStatus effectiveStatus([DateTime? now]) {
    if (status == MirrorStatus.healthy && consecutiveFailures == 0) {
      final at = lastSuccessAt;
      if (at == null) return MirrorStatus.unknown;
      final reference = (now ?? DateTime.now()).toUtc();
      if (reference.difference(at.toUtc()) > healthyFreshness) {
        return MirrorStatus.unknown;
      }
      return MirrorStatus.healthy;
    }
    return status;
  }

  MirrorHealthEntity recordSuccess({int? latency}) => copyWith(
    status: MirrorStatus.healthy,
    consecutiveFailures: 0,
    lastSuccessAt: DateTime.now().toUtc(),
    latencyMs: latency,
    lastErrorCode: null,
    lastErrorMessage: null,
  );

  MirrorHealthEntity recordFailure(String message, {ErrorCode? code}) {
    final failures = consecutiveFailures + 1;
    return copyWith(
      status: failures >= 3 ? MirrorStatus.down : MirrorStatus.degraded,
      consecutiveFailures: failures,
      lastFailureAt: DateTime.now().toUtc(),
      lastErrorCode: code,
      lastErrorMessage: message,
    );
  }

  MirrorHealthEntity reset() => copyWith(
    status: MirrorStatus.unknown,
    consecutiveFailures: 0,
    lastErrorCode: null,
    lastErrorMessage: null,
    latencyMs: null,
  );
}
