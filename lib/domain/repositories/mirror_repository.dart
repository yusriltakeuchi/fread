import 'package:dartz/dartz.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/domain/entities/mirror/mirror_entities.dart';

abstract interface class MirrorRepository {
  FutureResult<List<MirrorHealthEntity>> probeAll();

  FutureResult<MirrorHealthEntity> probe(String mirrorId);

  FutureResult<Unit> resetHealth([String? mirrorId]);

  Future<List<MirrorHealthEntity>> health();

  Future<Unit> recordSuccess(String mirrorId, {int? latencyMs});

  Future<Unit> recordFailure(String mirrorId, String message);

  Future<Unit> setPreferred(String? mirrorId);

  Future<String?> preferredId();
}
