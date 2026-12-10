import 'package:freezed_annotation/freezed_annotation.dart';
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
    @Default(MirrorKind.native) MirrorKind kind,
    @Default(0) int order,
  }) = _MirrorSourceEntity;

  factory MirrorSourceEntity.fromJson(Map<String, dynamic> json) =>
      _$MirrorSourceEntityFromJson(json);
}

@freezed
abstract class MirrorHealthEntity with _$MirrorHealthEntity {
  const MirrorHealthEntity._();

  const factory MirrorHealthEntity({
    required String mirrorId,
    @Default(MirrorStatus.unknown) MirrorStatus status,
    @Default(0) int consecutiveFailures,
    DateTime? lastSuccessAt,
    DateTime? lastFailureAt,
    int? latencyMs,
    String? lastErrorMessage,
  }) = _MirrorHealthEntity;

  factory MirrorHealthEntity.fromJson(Map<String, dynamic> json) =>
      _$MirrorHealthEntityFromJson(json);

  MirrorHealthEntity recordSuccess({int? latency}) => copyWith(
    status: MirrorStatus.healthy,
    consecutiveFailures: 0,
    lastSuccessAt: DateTime.now().toUtc(),
    latencyMs: latency,
    lastErrorMessage: null,
  );

  MirrorHealthEntity recordFailure(String message) {
    final failures = consecutiveFailures + 1;
    return copyWith(
      status: failures >= 3 ? MirrorStatus.down : MirrorStatus.degraded,
      consecutiveFailures: failures,
      lastFailureAt: DateTime.now().toUtc(),
      lastErrorMessage: message,
    );
  }

  MirrorHealthEntity reset() => copyWith(
    status: MirrorStatus.unknown,
    consecutiveFailures: 0,
    lastErrorMessage: null,
    latencyMs: null,
  );
}
