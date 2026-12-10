import 'dart:collection';
import 'dart:isolate';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/networks/error_handler.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/parsing/article_parser.dart';
import 'package:fread/core/parsing/url_normalizer.dart';
import 'package:fread/core/storage/article_file_store.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/core/utils/log_utils.dart';
import 'package:fread/domain/entities/article/article_entities.dart';
import 'package:fread/domain/entities/library/download_models.dart';
import 'package:fread/domain/entities/library/library_entities.dart';
import 'package:fread/domain/entities/mirror/mirror_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/repositories/article/article_repository.dart';
import 'package:fread/domain/services/mirror_resolver.dart';
import 'package:fread/infrastructure/datasources/article/article_remote_data_source.dart';

const int _isolateParseThresholdBytes = 300 * 1024;

class ArticleRepositoryImpl implements ArticleRepository {
  ArticleRepositoryImpl({
    required this._remote,
    required this._files,
    required this._resolver,
    String? baseUrl,
  }) : _baseUrl = baseUrl ?? Endpoint.mirrorBase;

  final ArticleRemoteDataSource _remote;
  final ArticleFileStore _files;
  final MirrorResolver _resolver;
  final String _baseUrl;

  final LinkedHashMap<String, ArticleEntity> _cache = LinkedHashMap();

  String _cacheKey(String target, String? mirrorId) {
    final canonical = UrlNormalizer.canonicalize(target);
    final keyPart = canonical.isNotEmpty ? canonical : target.trim();
    return '${mirrorId ?? _resolver.preferredId ?? 'auto'}|$keyPart';
  }

  @override
  FutureResult<ArticleEntity> fetch({
    required String target,
    bool refresh = false,
    String? mirrorId,
    CancellationToken? cancel,
  }) async {
    final key = _cacheKey(target, mirrorId);
    if (!refresh && _cache.containsKey(key)) {
      // True LRU: promote accessed entry to most-recent position.
      final hit = _cache.remove(key)!;
      _cache[key] = hit;
      return Right(hit);
    }

    MirrorSourceEntity? resolvedSource;
    try {
      cancel?.throwIfCancelled();
      final normalized = UrlNormalizer.normalizeTarget(target);
      final String url;
      if (mirrorId != null) {
        url =
            _resolver.resolveOn(mirrorId, normalized) ??
            UrlNormalizer.mirrorPath(normalized);
      } else if (normalized.startsWith('http://') ||
          normalized.startsWith('https://')) {
        final known = _resolver.sourceForUrl(normalized);
        if (known != null) {
          url = normalized;
        } else {
          url =
              _resolver.resolve(normalized) ??
              UrlNormalizer.toMirror(normalized, baseUrl: _baseUrl);
        }
      } else {
        url = UrlNormalizer.mirrorPath(normalized, baseUrl: _baseUrl);
      }

      resolvedSource = _resolver.sourceForUrl(url);
      final dioCancel = CancelToken();
      cancel?.addListener(dioCancel.cancel);
      final response = await _remote.fetchHtml(url, cancelToken: dioCancel);
      final failure = response.failureOrNull;
      if (failure != null) {
        if (failure.code != ErrorCode.cancelled &&
            failure.code != ErrorCode.articleNotFound) {
          _resolver.reportFailure(
            resolvedSource?.id,
            failure.message,
            failure.code,
          );
        }
        return Left(failure);
      }

      final html = response.valueOrNull ?? '';
      final base = _baseFor(resolvedSource);
      final path = _pathFor(url, base);
      final sourceId = resolvedSource?.id ?? 'freedium';

      final ArticleEntity article;
      if (html.length > _isolateParseThresholdBytes) {
        final map = await Isolate.run(() {
          final parsed = ArticleParser.parse(
            html,
            path: path,
            baseUrl: base,
            mirrorId: sourceId,
          );
          return parsed.toJson();
        });
        article = ArticleEntity.fromJson(map);
      } else {
        article = ArticleParser.parse(
          html,
          path: path,
          baseUrl: base,
          mirrorId: sourceId,
        );
      }

      _cache.remove(key);
      if (_cache.length >= Endpoint.articleCacheSize) {
        _cache.remove(_cache.keys.first);
      }
      _cache[key] = article;
      _resolver.reportSuccess(resolvedSource?.id);
      return Right(article);
    } catch (error) {
      final failure = ErrorHandler.fromException(error);
      if (failure.code != ErrorCode.cancelled &&
          failure.code != ErrorCode.articleNotFound &&
          failure.code != ErrorCode.invalidUrl) {
        _resolver.reportFailure(
          resolvedSource?.id,
          failure.message,
          failure.code,
        );
      }
      AppLog.w('Could not fetch article ${AppLog.redactUrl(target)}', error);
      return Left(failure);
    }
  }

  @override
  FutureResult<ArticleEntity?> readOffline(String target) async {
    try {
      final canonical = UrlNormalizer.canonicalize(target);
      if (canonical.isNotEmpty) {
        final byUrl = await _files.readOfflineByUrl(canonical);
        if (byUrl != null) return Right(byUrl);
      }

      final normalized = UrlNormalizer.normalizeTarget(target);
      final slug = normalized.startsWith('http')
          ? Uri.parse(normalized).path.replaceAll(RegExp(r'^/+'), '')
          : normalized;
      final bySlug = await _files.readOfflineBySlug(slug);
      if (bySlug != null) return Right(bySlug);
      return const Right(null);
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<OfflineArticleEntity?> getOfflineMeta(String target) async {
    try {
      final canonical = UrlNormalizer.canonicalize(target);
      String? slug;
      try {
        final normalized = UrlNormalizer.normalizeTarget(target);
        slug = normalized.startsWith('http')
            ? Uri.parse(normalized).path.replaceAll(RegExp(r'^/+'), '')
            : normalized;
      } catch (_) {
        slug = target.trim();
      }
      final meta = await _files.getOfflineMeta(
        canonicalUrl: canonical.isNotEmpty ? canonical : target,
        slug: slug,
      );
      return Right(meta);
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  Future<Either<Failure, OfflineDownloadResult>> downloadOffline({
    required ArticleEntity article,
    bool fullSizeImages = false,
    void Function(OfflineProgress)? onProgress,
    CancellationToken? cancel,
  }) async {
    try {
      final result = await _files.download(
        article,
        fullSizeImages: fullSizeImages,
        onProgress: onProgress,
        cancel: cancel,
      );
      return Right(result);
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<Unit> deleteOffline(String slug) async {
    try {
      await _files.deleteOffline(slug);
      return const Right(unit);
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  String _baseFor(MirrorSourceEntity? source) {
    if (source == null) return _baseUrl;
    if (source.kind == MirrorKind.native) {
      return source.urlTemplate
          .split('{url}')
          .first
          .replaceAll(RegExp(r'/+$'), '');
    }
    return 'https://medium.com';
  }

  String _pathFor(String url, String base) {
    if (url.startsWith('$base/')) {
      return url.substring(base.length + 1);
    }
    return url;
  }

  void clearCache() => _cache.clear();
}
