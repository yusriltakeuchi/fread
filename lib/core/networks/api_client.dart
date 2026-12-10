import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:fread/config/app_config.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/networks/error_handler.dart';
import 'package:fread/core/networks/exceptions.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/utils/log_utils.dart';

class ApiClient {
  ApiClient({Dio? dio, String? baseUrl})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: baseUrl ?? Endpoint.mirrorBase,
              connectTimeout: Endpoint.connectTimeout,
              receiveTimeout: Endpoint.receiveTimeout,
              sendTimeout: Endpoint.connectTimeout,
              followRedirects: true,
              maxRedirects: 5,
              responseType: ResponseType.plain,
              validateStatus: (status) => status != null && status < 500,
              headers: {
                'User-Agent': Endpoint.userAgent,
                'Accept': Endpoint.accept,
                'Accept-Language': Endpoint.acceptLanguage,
                'Cache-Control': 'no-cache',
              },
            ),
          ) {
    final hasRetry = _dio.interceptors.any((i) => i is RetryInterceptor);
    if (!hasRetry) {
      _dio.interceptors.add(
        RetryInterceptor(
          dio: _dio,
          retries: Endpoint.retryCount,
          retryDelays: Endpoint.retryDelays,
          logPrint: (message) => AppLog.d(message),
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
    }
  }

  final Dio _dio;

  Dio get dio => _dio;

  void dispose() {
    _dio.close();
  }

  /// Fetches an HTML or XML document as text.
  FutureResult<String> getText(
    String url, {
    Duration? timeout,
    Map<String, String>? headers,
    bool expectMarkup = true,
    CancelToken? cancelToken,
  }) async {
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      return const Left(
        Failure(
          code: ErrorCode.invalidUrl,
          message: 'A mirror request needs an absolute URL.',
          displayMessage: 'The link is not valid.',
        ),
      );
    }

    try {
      final response = await _dio.get<String>(
        url,
        cancelToken: cancelToken,
        options: Options(
          responseType: ResponseType.plain,
          receiveTimeout: timeout ?? Endpoint.receiveTimeout,
          headers: headers,
        ),
      );
      _checkStatus(response.statusCode);
      final data = response.data;
      if (data == null) {
        throw const ParseException('The response body was empty.');
      }
      final contentType =
          (response.headers.value('content-type') ?? '').toLowerCase();
      final isExplicitNonMarkup = contentType.contains('application/json') ||
          contentType.contains('application/octet-stream');
      final looksLikeMarkup = data.trimLeft().startsWith('<');
      if (expectMarkup &&
          contentType.isNotEmpty &&
          (isExplicitNonMarkup ||
              (!contentType.contains('html') &&
                  !contentType.contains('xml') &&
                  !looksLikeMarkup))) {
        throw ParseException('Expected HTML or XML but received $contentType.');
      }
      return Right(data);
    } catch (error) {
      AppLog.w('GET ${AppLog.redactUrl(url)} failed', error);
      return Left(ErrorHandler.fromException(error));
    }
  }

  /// Fetches raw bytes (images, favicon-style resources).
  FutureResult<List<int>> getBytes(
    String url, {
    Duration? timeout,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) async {
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      return const Left(
        Failure(
          code: ErrorCode.invalidUrl,
          message: 'An image request needs an absolute URL.',
          displayMessage: 'The link is not valid.',
        ),
      );
    }

    try {
      final response = await _dio.get<List<int>>(
        url,
        cancelToken: cancelToken,
        options: Options(
          responseType: ResponseType.bytes,
          receiveTimeout: timeout ?? Endpoint.corpusTimeout,
          headers: headers,
        ),
      );
      _checkStatus(response.statusCode);
      final contentLength = int.tryParse(
        response.headers.value('content-length') ?? '',
      );
      if (contentLength != null && contentLength > Endpoint.maxImageBytes) {
        throw const ParseException('Image exceeds the 15 MB size cap.');
      }
      final data = response.data;
      if (data == null || data.isEmpty) {
        throw const ParseException('The response body was empty.');
      }
      if (data.length > Endpoint.maxImageBytes) {
        throw const ParseException('Image exceeds the 15 MB size cap.');
      }
      final contentType =
          (response.headers.value('content-type') ?? '').toLowerCase();
      if (contentType.isEmpty || !contentType.startsWith('image/')) {
        throw ParseException(
          'Expected an image/* content-type but received '
          '${contentType.isEmpty ? 'none' : contentType}.',
        );
      }
      return Right(data);
    } catch (error) {
      AppLog.w('GET bytes ${AppLog.redactUrl(url)} failed', error);
      return Left(ErrorHandler.fromException(error));
    }
  }

  /// Lightweight probe used by the mirror health screen (8s timeout).
  Future<({int status, int latencyMs, bool cancelled})> probe(
    String url, {
    CancelToken? cancelToken,
  }) async {
    final watch = Stopwatch()..start();
    try {
      final response = await _dio.get<String>(
        url,
        cancelToken: cancelToken,
        options: Options(
          responseType: ResponseType.plain,
          connectTimeout: Endpoint.probeTimeout,
          receiveTimeout: Endpoint.probeTimeout,
          followRedirects: true,
        ),
      );
      watch.stop();
      return (
        status: response.statusCode ?? 0,
        latencyMs: watch.elapsedMilliseconds,
        cancelled: false,
      );
    } catch (error) {
      watch.stop();
      if (error is DioException) {
        if (error.type == DioExceptionType.cancel) {
          return (
            status: 0,
            latencyMs: watch.elapsedMilliseconds,
            cancelled: true,
          );
        }
        return (
          status: error.response?.statusCode ?? 0,
          latencyMs: watch.elapsedMilliseconds,
          cancelled: false,
        );
      }
      if (!EnvConfig.isProd) AppLog.d('probe failed', error);
      return (
        status: 0,
        latencyMs: watch.elapsedMilliseconds,
        cancelled: false,
      );
    }
  }

  void _checkStatus(int? status) {
    if (status == null) return;
    if (status == 429) {
      throw const RateLimitException(
        'The mirror is rate-limiting requests right now.',
      );
    }
    if (status == 404) {
      throw const ArticleNotFoundException('HTTP 404', status: 404);
    }
    if (status == 401 || status == 403) {
      throw AccessDeniedException('HTTP $status', status: status);
    }
    if (status >= 500) {
      throw MirrorUnavailableException('HTTP $status', status: status);
    }
    if (status >= 400) {
      throw MirrorUnavailableException('HTTP $status', status: status);
    }
  }
}
