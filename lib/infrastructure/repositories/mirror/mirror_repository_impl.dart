import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:fread/core/networks/api_client.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/storage/app_preferences.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/core/utils/worker_pool.dart';
import 'package:fread/domain/entities/mirror/mirror_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/repositories/mirror/mirror_repository.dart';
import 'package:fread/domain/services/mirror_resolver.dart';

class MirrorRepositoryImpl implements MirrorRepository {
  MirrorRepositoryImpl({
    required this._prefs,
    required this._api,
    required this._resolver,
  });

  final AppPreferences _prefs;
  final ApiClient _api;
  final MirrorResolver _resolver;

  @override
  Future<List<MirrorHealthEntity>> health() async => _resolver.health;

  @override
  Future<String?> preferredId() async => _resolver.preferredId;

  @override
  FutureResult<List<MirrorHealthEntity>> probeAll({
    CancellationToken? cancel,
  }) async {
    await runWorkerPool(
      items: _resolver.sources,
      workers: 5,
      cancel: cancel,
      task: (source) async {
        await _probeSource(source, cancel: cancel);
      },
    );
    await _persist();
    return Right(_resolver.health);
  }

  @override
  FutureResult<MirrorHealthEntity> probe(
    String mirrorId, {
    CancellationToken? cancel,
  }) async {
    MirrorSourceEntity? source;
    for (final candidate in _resolver.sources) {
      if (candidate.id == mirrorId || candidate.aliases.contains(mirrorId)) {
        source = candidate;
        break;
      }
    }
    if (source == null) {
      return const Left(
        Failure(
          code: ErrorCode.mirrorUnavailable,
          message: 'Unknown mirror',
          displayMessage: 'Unknown mirror.',
        ),
      );
    }
    final health = await _probeSource(source, cancel: cancel);
    await _persist();
    return Right(health);
  }

  Future<MirrorHealthEntity> _probeSource(
    MirrorSourceEntity source, {
    CancellationToken? cancel,
  }) async {
    if (cancel?.isCancelled ?? false) return _resolver.healthFor(source.id);
    final url = _probeUrl(source);
    final dioCancel = CancelToken();
    cancel?.addListener(dioCancel.cancel);
    final result = await _api.probe(url, cancelToken: dioCancel);
    if (result.cancelled || (cancel?.isCancelled ?? false)) {
      return _resolver.healthFor(source.id);
    }
    final healthy = result.status >= 200 && result.status < 400;
    if (healthy) {
      _resolver.reportSuccessWithLatency(source.id, result.latencyMs);
    } else {
      final code = result.status == 429
          ? ErrorCode.rateLimited
          : result.status == 0
          ? ErrorCode.networkError
          : ErrorCode.mirrorUnavailable;
      _resolver.reportFailure(
        source.id,
        result.status == 0 ? 'Unreachable' : 'HTTP ${result.status}',
        code,
      );
    }
    return _resolver.healthFor(source.id);
  }

  String _probeUrl(MirrorSourceEntity source) {
    if (source.kind == MirrorKind.native) {
      final base = source.urlTemplate
          .split('{url}')
          .first
          .replaceAll(RegExp(r'/+$'), '');
      return '$base/';
    }
    return 'https://${source.displayUrl}/';
  }

  @override
  FutureResult<Unit> resetHealth([String? mirrorId]) async {
    _resolver.resetHealth(mirrorId);
    await _persist();
    return const Right(unit);
  }

  @override
  Future<Unit> recordSuccess(String mirrorId, {int? latencyMs}) async {
    if (latencyMs == null) {
      _resolver.reportSuccess(mirrorId);
    } else {
      _resolver.reportSuccessWithLatency(mirrorId, latencyMs);
    }
    await _persist();
    return unit;
  }

  @override
  Future<Unit> recordFailure(
    String mirrorId,
    String message, {
    ErrorCode? code,
  }) async {
    _resolver.reportFailure(mirrorId, message, code);
    await _persist();
    return unit;
  }

  @override
  Future<Unit> setPreferred(String? mirrorId) async {
    _resolver.setPreferred(mirrorId);
    final settings = _prefs.readSettings().copyWith(
      preferredMirrorId: _resolver.preferredId,
    );
    await _prefs.writeSettings(settings);
    return unit;
  }

  Future<void> _persist() async {
    final health = {for (final item in _resolver.health) item.mirrorId: item};
    await _prefs.writeMirrorHealth(health);
  }
}
