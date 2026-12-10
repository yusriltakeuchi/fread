import 'package:dartz/dartz.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/networks/error_handler.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/parsing/search_ranker.dart';
import 'package:fread/core/parsing/slug_utils.dart';
import 'package:fread/core/storage/corpus_cache_store.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/core/utils/worker_pool.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/search/search_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/repositories/article_repository.dart';
import 'package:fread/domain/repositories/corpus_repository.dart';

class CorpusRepositoryImpl implements CorpusRepository {
  CorpusRepositoryImpl({
    required this._cache,
    required this._articles,
    String? baseUrl,
  }) : _baseUrl = (baseUrl ?? Endpoint.mirrorBase).replaceAll(
         RegExp(r'/+$'),
         '',
       );

  final CorpusCacheStore _cache;
  final ArticleRepository _articles;
  final String _baseUrl;

  @override
  FutureResult<List<CorpusSitemapEntity>> index({bool refresh = false}) async {
    try {
      return Right(await _cache.index(refresh: refresh));
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<List<CorpusHitEntity>> latest({
    DateTime? since,
    int limit = 40,
    void Function(SearchProgressEntity)? onProgress,
  }) async {
    try {
      final entries =
          (await _cache.index())
              .where(
                (entry) => since == null || !entry.day.isBefore(since.toUtc()),
              )
              .toList()
            ..sort((a, b) => b.day.compareTo(a.day));

      final hits = <CorpusHitEntity>[];
      final seen = <String>{};
      var scanned = 0;
      var errors = 0;

      for (var i = 0; i < entries.length; i++) {
        if (hits.length >= limit) break;
        final entry = entries[i];
        try {
          final urls = await _cache.dayUrls(entry);
          scanned += urls.length;
          for (final url in urls) {
            if (!seen.add(url)) continue;
            hits.add(
              CorpusHitEntity(
                url: url,
                slug: slugFromUrl(url),
                title: titleFromSlug(url),
                publishedAt: entry.day,
                score: 0,
              ),
            );
            if (hits.length >= limit) break;
          }
        } catch (_) {
          errors++;
        }
        onProgress?.call(
          SearchProgressEntity(
            done: i + 1,
            total: entries.length,
            urlsScanned: scanned,
            hits: hits.length,
            errors: errors,
          ),
        );
      }
      return Right(hits);
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<List<SearchResultEntity>> scan(
    SearchCriteriaEntity criteria, {
    void Function(SearchProgressEntity)? onProgress,
    CancellationToken? cancel,
  }) async {
    final query = criteria.query.trim();
    if (query.isEmpty) return const Right([]);
    final terms = termsOf(query);
    if (terms.isEmpty) return const Right([]);

    try {
      final entries = (await _cache.index(refresh: false)).where((entry) {
        if (criteria.since != null &&
            entry.day.isBefore(criteria.since!.toUtc())) {
          return false;
        }
        if (criteria.until != null &&
            entry.day.isAfter(criteria.until!.toUtc())) {
          return false;
        }
        return true;
      }).toList();

      final found = <String, CorpusHitEntity>{};
      final patterns = terms.map(termPattern).toList();
      final maxResults = criteria.corpusMaxResults.clamp(1, 4000);
      var scanned = 0;
      var errors = 0;
      var done = 0;

      await runWorkerPool(
        items: entries,
        workers: criteria.workers.clamp(1, 4),
        cancel: cancel,
        task: (entry) async {
          cancel?.throwIfCancelled();
          List<String> urls;
          try {
            urls = await _cache.dayUrls(entry);
          } catch (_) {
            errors++;
            urls = const [];
          }
          scanned += urls.length;
          for (final url in urls) {
            final text = slugText(url);
            if (!patterns.every((pattern) => pattern.hasMatch(text))) continue;
            if (found.containsKey(url)) continue;
            final score = terms
                .map((term) => termPattern(term).allMatches(text).length)
                .fold(0, (sum, value) => sum + value);
            found[url] = CorpusHitEntity(
              url: url,
              slug: slugFromUrl(url),
              title: titleFromSlug(url),
              publishedAt: entry.day,
              score: score,
            );
          }
          done++;
          if (found.length > maxResults * 2) {
            final keep = found.values.toList()
              ..sort((a, b) => b.score.compareTo(a.score));
            found
              ..clear()
              ..addEntries(
                keep.take(maxResults).map((hit) => MapEntry(hit.url, hit)),
              );
          }
          onProgress?.call(
            SearchProgressEntity(
              done: done,
              total: entries.length,
              urlsScanned: scanned,
              hits: found.length,
              errors: errors,
            ),
          );
        },
      );

      final ranked = found.values.toList()
        ..sort((a, b) {
          final byScore = b.score.compareTo(a.score);
          return byScore != 0 ? byScore : a.url.compareTo(b.url);
        });

      return Right(ranked.take(maxResults).map(_hitToResult).toList());
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<List<SearchResultEntity>> hydrate(
    List<CorpusHitEntity> hits, {
    String query = '',
    int limit = 15,
    void Function(SearchProgressEntity)? onProgress,
  }) async {
    final terms = termsOf(query);
    final candidates = hits.take(limit).toList();
    final results = <SearchResultEntity>[];
    var done = 0;
    var errors = 0;

    await runWorkerPool(
      items: candidates,
      workers: 6,
      task: (hit) async {
        try {
          final articleResult = await _articles.fetch(target: hit.url);
          final article = articleResult.valueOrNull;
          if (article != null) {
            final haystack = '${article.title}\n${article.markdown}';
            if (terms.isEmpty || matchesTerms(haystack, terms)) {
              final bodyHits = bodyScore(haystack, terms);
              final card = ArticleCardEntity(
                slug: hit.slug,
                title: article.title,
                url: '$baseUrl/${hit.url}',
                excerpt: article.subtitle.isNotEmpty
                    ? article.subtitle
                    : snippetFor(article.markdown, terms),
                creator: article.authorLabel,
                readingTime:
                    int.tryParse(
                      RegExp(
                            r'\d+',
                          ).firstMatch(article.readingTime)?.group(0) ??
                          '',
                    ) ??
                    0,
                publishedAt: article.publishedAt ?? hit.publishedAt,
                imageUrl: article.imageUrl,
                originalUrl: article.url,
                source: ArticleSource.corpus,
              );
              results.add(
                SearchResultEntity(
                  card: card,
                  score:
                      hit.score + bodyHits + titleBonus(article.title, terms),
                  matchKind: SearchMatchKind.verified,
                  snippet: snippetFor(article.markdown, terms),
                  verified: true,
                ),
              );
            }
          }
        } catch (_) {
          errors++;
        }
        done++;
        onProgress?.call(
          SearchProgressEntity(
            done: done,
            total: candidates.length,
            hits: results.length,
            errors: errors,
          ),
        );
      },
    );

    results.sort((a, b) => b.score.compareTo(a.score));
    return Right(results);
  }

  String get baseUrl => _baseUrl;

  SearchResultEntity _hitToResult(CorpusHitEntity hit) => SearchResultEntity(
    card: ArticleCardEntity(
      slug: hit.slug,
      title: hit.title,
      url: '$_baseUrl/${hit.url}',
      publishedAt: hit.publishedAt,
      originalUrl: hit.url,
      source: ArticleSource.corpus,
    ),
    score: hit.score,
    matchKind: SearchMatchKind.slug,
    snippet: hit.title,
  );
}
