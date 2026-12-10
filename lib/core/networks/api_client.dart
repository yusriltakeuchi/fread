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
              error.type == DioExceptionType.receiveTimeout;
        },
      ),
    );
  }

  final Dio _dio;

  Dio get dio => _dio;

  /// Fetches an HTML or XML document as text.
  FutureResult<String> getText(
    String url, {
    Duration? timeout,
    Map<String, String>? headers,
    bool expectMarkup = true,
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
      // Some CDNs serve XML with a generic content type. Trust a payload that
      // clearly starts with a markup tag instead of rejecting it.
      final contentType = response.headers.value('content-type') ?? '';
      final looksLikeMarkup = data.trimLeft().startsWith('<');
      if (expectMarkup &&
          contentType.isNotEmpty &&
          !contentType.contains('html') &&
          !contentType.contains('xml') &&
          !looksLikeMarkup) {
        throw ParseException('Expected HTML or XML but received $contentType.');
      }
      return Right(data);
    } catch (error) {
      AppLog.w('GET $url failed', error);
      return Left(ErrorHandler.fromException(error));
    }
  }

  /// Fetches raw bytes (images, favicon-style resources).
  FutureResult<List<int>> getBytes(
    String url, {
    Duration? timeout,
    Map<String, String>? headers,
  }) async {
    try {
      final response = await _dio.get<List<int>>(
        url,
        options: Options(
          responseType: ResponseType.bytes,
          receiveTimeout: timeout ?? Endpoint.corpusTimeout,
          headers: headers,
        ),
      );
      _checkStatus(response.statusCode);
      final data = response.data;
      if (data == null || data.isEmpty) {
        throw const ParseException('The response body was empty.');
      }
      final contentType = response.headers.value('content-type') ?? '';
      if (contentType.isNotEmpty && !contentType.startsWith('image/')) {
        throw ParseException('Expected an image but received $contentType.');
      }
      return Right(data);
    } catch (error) {
      AppLog.w('GET bytes $url failed', error);
      return Left(ErrorHandler.fromException(error));
    }
  }

  /// Simple probe used by the mirror health screen.
  Future<({int status, int latencyMs})> probe(String url) async {
    final watch = Stopwatch()..start();
    try {
      final response = await _dio.get<String>(
        url,
        options: Options(
          responseType: ResponseType.plain,
          receiveTimeout: const Duration(seconds: 12),
          followRedirects: true,
        ),
      );
      watch.stop();
      return (
        status: response.statusCode ?? 0,
        latencyMs: watch.elapsedMilliseconds,
      );
    } catch (error) {
      watch.stop();
      if (error is DioException) {
        return (
          status: error.response?.statusCode ?? 0,
          latencyMs: watch.elapsedMilliseconds,
        );
      }
      if (!EnvConfig.isProd) AppLog.d('probe failed', error);
      return (status: 0, latencyMs: watch.elapsedMilliseconds);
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
