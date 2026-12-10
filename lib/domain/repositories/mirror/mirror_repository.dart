import 'package:dartz/dartz.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/domain/entities/mirror/mirror_entities.dart';

abstract interface class MirrorRepository {
  FutureResult<List<MirrorHealthEntity>> probeAll({CancellationToken? cancel});

  FutureResult<MirrorHealthEntity> probe(
    String mirrorId, {
    CancellationToken? cancel,
  });

  FutureResult<Unit> resetHealth([String? mirrorId]);

  Future<List<MirrorHealthEntity>> health();

  Future<Unit> recordSuccess(String mirrorId, {int? latencyMs});

  Future<Unit> recordFailure(
    String mirrorId,
    String message, {
    ErrorCode? code,
  });

  Future<Unit> setPreferred(String? mirrorId);

  Future<String?> preferredId();
}
