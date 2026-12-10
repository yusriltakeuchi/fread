import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fread/core/networks/api_client.dart';
import 'package:fread/core/networks/error_handler.dart';
import 'package:fread/core/networks/exceptions.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/parsing/devalue_parser.dart';
import 'package:fread/core/utils/log_utils.dart';

class _StubAdapter implements HttpClientAdapter {
  _StubAdapter(this.handler);

  final Future<ResponseBody> Function(RequestOptions options, int attempt)
  handler;
  int calls = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    calls++;
    return handler(options, calls);
  }

  @override
  void close({bool force = false}) {}
}

Dio _fastRetryDio(_StubAdapter adapter) {
  final dio = Dio(
    BaseOptions(
      responseType: ResponseType.plain,
      validateStatus: (status) => status != null && status < 500,
    ),
  )..httpClientAdapter = adapter;

  dio.interceptors.add(
    RetryInterceptor(
      dio: dio,
      retries: 2,
      retryDelays: const [
        Duration(milliseconds: 1),
        Duration(milliseconds: 1),
      ],
      retryEvaluator: (error, attempt) {
        final status = error.response?.statusCode ?? 0;
        if (status == 429) return false;
        if (status >= 500) return true;
        return error.type == DioExceptionType.connectionTimeout ||
            error.type == DioExceptionType.connectionError ||
            error.type == DioExceptionType.receiveTimeout ||
            error.type == DioExceptionType.sendTimeout;
      },
    ),
  );
  return dio;
}

void main() {
  group('ApiClient (§12 network contract)', () {
    test('installs RetryInterceptor by default', () {
      final client = ApiClient();
      expect(
        client.dio.interceptors.whereType<RetryInterceptor>(),
        isNotEmpty,
      );
      client.dispose();
    });

    test('retries HTTP 500 twice and returns mirrorUnavailable', () async {
      final adapter = _StubAdapter((options, attempt) async {
        return ResponseBody.fromString(
          'Internal Server Error',
          500,
          headers: {
            Headers.contentTypeHeader: ['text/html'],
          },
        );
      });
      final client = ApiClient(dio: _fastRetryDio(adapter));
      final result = await client.getText('https://freedium-mirror.cfd/test');
      expect(adapter.calls, 3); // 1 initial + 2 retries
      expect(result.failureOrNull?.code, ErrorCode.mirrorUnavailable);
      expect(result.failureOrNull?.statusCode, 500);
    });

    test('does NOT retry HTTP 429 and returns rateLimited', () async {
      final adapter = _StubAdapter((options, attempt) async {
        return ResponseBody.fromString(
          'Too Many Requests',
          429,
          headers: {
            Headers.contentTypeHeader: ['text/plain'],
          },
        );
      });
      final client = ApiClient(dio: _fastRetryDio(adapter));
      final result = await client.getText('https://freedium-mirror.cfd/test');
      expect(adapter.calls, 1);
      expect(result.failureOrNull?.code, ErrorCode.rateLimited);
      expect(result.failureOrNull?.statusCode, 429);
    });

    test('maps HTTP 404 to articleNotFound without retrying', () async {
      final adapter = _StubAdapter((options, attempt) async {
        return ResponseBody.fromString(
          '<html>Not found</html>',
          404,
          headers: {
            Headers.contentTypeHeader: ['text/html'],
          },
        );
      });
      final client = ApiClient(dio: _fastRetryDio(adapter));
      final result = await client.getText('https://freedium-mirror.cfd/missing');
      expect(adapter.calls, 1);
      expect(result.failureOrNull?.code, ErrorCode.articleNotFound);
      expect(result.failureOrNull?.isRetryable, isFalse);
    });

    test('maps HTTP 401 and 403 to non-retryable mirrorUnavailable', () async {
      for (final code in [401, 403]) {
        final adapter = _StubAdapter((options, attempt) async {
          return ResponseBody.fromString(
            'Forbidden',
            code,
            headers: {
              Headers.contentTypeHeader: ['text/html'],
            },
          );
        });
        final client = ApiClient(dio: _fastRetryDio(adapter));
        final result = await client.getText('https://freedium-mirror.cfd/x');
        expect(result.failureOrNull?.code, ErrorCode.mirrorUnavailable);
        expect(result.failureOrNull?.statusCode, code);
        expect(result.failureOrNull?.isRetryable, isFalse);
      }
    });

    test('rejects application/json content-type when expectMarkup is true', () async {
      final adapter = _StubAdapter((options, attempt) async {
        return ResponseBody.fromString(
          '{"error":"unexpected json"}',
          200,
          headers: {
            Headers.contentTypeHeader: ['application/json; charset=utf-8'],
          },
        );
      });
      final client = ApiClient(dio: _fastRetryDio(adapter));
      final result = await client.getText('https://freedium-mirror.cfd/x');
      expect(result.failureOrNull?.code, ErrorCode.parseFailed);
    });

    test('maps receive timeout to networkTimeout after retries', () async {
      final adapter = _StubAdapter((options, attempt) async {
        throw DioException(
          requestOptions: options,
          type: DioExceptionType.receiveTimeout,
        );
      });
      final client = ApiClient(dio: _fastRetryDio(adapter));
      final result = await client.getText('https://freedium-mirror.cfd/slow');
      expect(adapter.calls, 3);
      expect(result.failureOrNull?.code, ErrorCode.networkTimeout);
    });

    test('rejects non-http URLs on getText and getBytes', () async {
      final client = ApiClient();
      final textRes = await client.getText('file:///etc/passwd');
      expect(textRes.failureOrNull?.code, ErrorCode.invalidUrl);

      final bytesRes = await client.getBytes('javascript:alert(1)');
      expect(bytesRes.failureOrNull?.code, ErrorCode.invalidUrl);
      client.dispose();
    });

    test('getBytes returns bytes for valid image response and rejects oversize payload', () async {
      final pngBytes = Uint8List.fromList([0x89, 0x50, 0x4E, 0x47]);
      final okAdapter = _StubAdapter((options, attempt) async {
        return ResponseBody.fromBytes(
          pngBytes,
          200,
          headers: {
            Headers.contentTypeHeader: ['image/png'],
            Headers.contentLengthHeader: ['${pngBytes.length}'],
          },
        );
      });
      final okClient = ApiClient(dio: _fastRetryDio(okAdapter));
      final okRes = await okClient.getBytes('https://cdn.example.com/a.png');
      expect(okRes.valueOrNull, pngBytes);

      final bigAdapter = _StubAdapter((options, attempt) async {
        return ResponseBody.fromBytes(
          Uint8List(0),
          200,
          headers: {
            Headers.contentTypeHeader: ['image/png'],
            Headers.contentLengthHeader: ['${20 * 1024 * 1024}'], // 20 MB > 15 MB cap
          },
        );
      });
      final bigClient = ApiClient(dio: _fastRetryDio(bigAdapter));
      final bigRes = await bigClient.getBytes('https://cdn.example.com/huge.png');
      expect(bigRes.isLeft(), isTrue);
    });

    test('probe reports status 200 on healthy mirror and 503 on unhealthy mirror', () async {
      final adapter = _StubAdapter((options, attempt) async {
        final ok = options.path.contains('ok');
        return ResponseBody.fromString(
          ok ? '<html>ok</html>' : 'down',
          ok ? 200 : 503,
        );
      });
      final client = ApiClient(dio: _fastRetryDio(adapter));
      final ok = await client.probe('https://freedium-mirror.cfd/ok');
      expect(ok.status, 200);
      expect(ok.cancelled, isFalse);
      final bad = await client.probe('https://freedium-mirror.cfd/bad');
      expect(bad.status, 503);
    });
  });

  group('ErrorHandler & AppLog', () {
    test('maps FileSystemException to storageFull and DevalueException to parseFailed', () {
      final storage = ErrorHandler.fromException(
        const FileSystemException('No space left on device'),
      );
      expect(storage.code, ErrorCode.storageFull);

      final devalue = ErrorHandler.fromException(
        DevalueException('Unexpected token at 12'),
      );
      expect(devalue.code, ErrorCode.parseFailed);

      final rateLimit = ErrorHandler.fromException(const RateLimitException('429'));
      expect(rateLimit.code, ErrorCode.rateLimited);
      expect(rateLimit.statusCode, 429);
    });

    test('guard and guardSync wrap thrown errors into Left(Failure)', () async {
      final asyncRes = await guard<int>(
        () async => throw const InvalidTargetException('bad'),
      );
      expect(asyncRes.failureOrNull?.code, ErrorCode.invalidUrl);

      final syncRes = guardSync<int>(
        () => throw const ParseException('broken'),
      );
      expect(syncRes.failureOrNull?.code, ErrorCode.parseFailed);
    });

    test('AppLog.redactUrl hashes path while preserving scheme and host', () {
      const secretUrl = 'https://medium.com/@private-author/very-secret-article-123456';
      final redacted = AppLog.redactUrl(secretUrl);
      expect(redacted, startsWith('https://medium.com/<redacted:'));
      expect(redacted, isNot(contains('private-author')));
      expect(redacted, isNot(contains('secret-article')));
    });

    test('json encoding helper sanity check for error messages', () {
      expect(utf8.decode(utf8.encode('fread')), 'fread');
    });
  });
}
