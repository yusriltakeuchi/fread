import 'package:dartz/dartz.dart';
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
import 'package:fread/domain/entities/mirror/mirror_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/repositories/article_repository.dart';
import 'package:fread/domain/services/mirror_resolver.dart';
import 'package:fread/infrastructure/datasources/article_remote_data_source.dart';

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

  final Map<String, ArticleEntity> _cache = {};

  @override
  FutureResult<ArticleEntity> fetch({
    required String target,
    bool refresh = false,
    String? mirrorId,
  }) async {
    final cacheKey = target.trim();
    if (!refresh && _cache.containsKey(cacheKey)) {
      return Right(_cache[cacheKey]!);
    }

    try {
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

      final response = await _remote.fetchHtml(url);
      final failure = response.failureOrNull;
      if (failure != null) return Left(failure);

      final html = response.valueOrNull ?? '';
      final source = _resolver.sourceForUrl(url);
      final base = _baseFor(source);
      final path = _pathFor(url, base);
      final article = ArticleParser.parse(
        html,
        path: path,
        baseUrl: base,
        mirrorId: source?.id ?? 'freedium',
      );

      if (_cache.length >= Endpoint.articleCacheSize) {
        _cache.remove(_cache.keys.first);
      }
      _cache[cacheKey] = article;
      _resolver.reportSuccess(source?.id);
      return Right(article);
    } catch (error) {
      AppLog.w('Could not fetch article $target', error);
      return Left(ErrorHandler.fromException(error));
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
  Future<Either<Failure, OfflineDownloadResult>> downloadOffline({
    required ArticleEntity article,
    void Function(OfflineProgress)? onProgress,
    CancellationToken? cancel,
  }) async {
    try {
      final result = await _files.download(
        article,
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
