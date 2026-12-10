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
import 'package:fread/domain/repositories/article/article_repository.dart';
import 'package:fread/domain/repositories/corpus/corpus_repository.dart';

/// Scans up to [Endpoint.corpusBatchSize] sitemap URLs per tick using a fast
/// ASCII pre-filter so non-matching URLs skip `Uri.tryParse` and regex work.
List<CorpusHitEntity> _scanBatch(
  List<String> urls,
  List<String> terms,
  DateTime day,
) {
  final patterns = terms
      .map(
        (t) => RegExp(r'(?<!\w)' + RegExp.escape(t), caseSensitive: false),
      )
      .toList();
  final hits = <CorpusHitEntity>[];
  for (final url in urls) {
    if (!url.contains('%')) {
      final lower = url.toLowerCase();
      if (!terms.every(lower.contains)) continue;
    }
    final text = slugText(url);
    if (!patterns.every((pattern) => pattern.hasMatch(text))) continue;
    var score = 0;
    for (final pattern in patterns) {
      score += pattern.allMatches(text).length;
    }
    hits.add(
      CorpusHitEntity(
        url: url,
        slug: slugFromUrl(url),
        title: titleFromSlug(url),
        publishedAt: day,
        score: score,
      ),
    );
  }
  return hits;
}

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
    DateTime? until,
    int limit = 40,
    bool refresh = false,
    void Function(SearchProgressEntity)? onProgress,
    CancellationToken? cancel,
  }) async {
    try {
      final entries =
          (await _cache.index(refresh: refresh, cancel: cancel)).where((entry) {
            if (since != null && entry.day.isBefore(since.toUtc())) {
              return false;
            }
            if (until != null && entry.day.isAfter(until.toUtc())) {
              return false;
            }
            return true;
          }).toList()
            ..sort((a, b) => b.day.compareTo(a.day));

      final hits = <CorpusHitEntity>[];
      final seen = <String>{};
      var scanned = 0;
      var errors = 0;
      final throttler = ProgressThrottler();

      for (var i = 0; i < entries.length; i++) {
        if (cancel?.isCancelled ?? false) break;
        if (hits.length >= limit) break;
        final entry = entries[i];
        try {
          final urls = await _cache.dayUrls(entry, cancel: cancel);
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
        if (throttler.shouldEmit(
          force: i + 1 == entries.length || hits.length >= limit,
        )) {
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
      }
      return Right(hits);
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<List<SearchResultEntity>> scan(
    SearchCriteriaEntity criteria, {
    bool refreshIndex = false,
    void Function(SearchProgressEntity)? onProgress,
    CancellationToken? cancel,
  }) async {
    final query = criteria.query.trim();
    if (query.isEmpty) return const Right([]);
    final terms = termsOf(query);
    if (terms.isEmpty) return const Right([]);

    try {
      final entries =
          (await _cache.index(refresh: refreshIndex, cancel: cancel)).where((
            entry,
          ) {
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
      final maxResults = criteria.corpusMaxResults.clamp(
        1,
        Endpoint.corpusMaxResults,
      );
      var scanned = 0;
      var errors = 0;
      var done = 0;
      final throttler = ProgressThrottler();

      await runWorkerPool(
        items: entries,
        workers: criteria.workers.clamp(1, Endpoint.corpusWorkers),
        cancel: cancel,
        task: (entry) async {
          cancel?.throwIfCancelled();
          List<String> urls;
          try {
            urls = await _cache.dayUrls(entry, cancel: cancel);
          } catch (_) {
            if (cancel?.isCancelled ?? false) return;
            errors++;
            urls = const [];
          }
          scanned += urls.length;

          // Scan in pre-filtered 2,000-URL chunks and yield between chunks so
          // the UI stays responsive without spawning dozens of short-lived
          // isolates inside the same IsolateGroup.
          for (var offset = 0;
              offset < urls.length;
              offset += Endpoint.corpusBatchSize) {
            if (cancel?.isCancelled ?? false) return;
            final end =
                (offset + Endpoint.corpusBatchSize).clamp(0, urls.length);
            final slice = urls.sublist(offset, end);
            final batchHits = _scanBatch(slice, terms, entry.day);
            for (final hit in batchHits) {
              found.putIfAbsent(hit.url, () => hit);
            }
            if (end < urls.length) {
              await Future<void>.delayed(Duration.zero);
            }
          }

          done++;
          if (found.length > maxResults * 2) {
            final keep = found.values.toList()
              ..sort((a, b) {
                final byScore = b.score.compareTo(a.score);
                return byScore != 0 ? byScore : a.url.compareTo(b.url);
              });
            found
              ..clear()
              ..addEntries(
                keep.take(maxResults).map((hit) => MapEntry(hit.url, hit)),
              );
          }
          if (throttler.shouldEmit(force: done >= entries.length)) {
            onProgress?.call(
              SearchProgressEntity(
                done: done,
                total: entries.length,
                urlsScanned: scanned,
                hits: found.length,
                errors: errors,
              ),
            );
          }
        },
      );

      final ranked = found.values.toList()
        ..sort((a, b) {
          final byScore = b.score.compareTo(a.score);
          return byScore != 0 ? byScore : a.url.compareTo(b.url);
        });
      final topHits = ranked.take(maxResults).toList();
      final wasCancelled = cancel?.isCancelled ?? false;

      if (wasCancelled || criteria.hydrateLimit <= 0 || topHits.isEmpty) {
        return Right(
          topHits
              .map(
                (hit) => _hitToResult(hit).copyWith(isPartial: wasCancelled),
              )
              .toList(),
        );
      }

      // Hydrate top N hits (default 15) and verify tokens in article body.
      final hydratedResult = await hydrate(
        topHits,
        query: query,
        limit: criteria.hydrateLimit,
        onProgress: onProgress,
        cancel: cancel,
      );
      final verified = hydratedResult.valueOrNull ?? const <SearchResultEntity>[];
      final verifiedSlugs = verified.map((r) => r.card.slug).toSet();

      if (criteria.verifiedOnly || verified.length >= 3) {
        return Right(verified);
      }

      // Spec (`FEATURES.md §11`): if fewer than 3 hydrate successfully, keep
      // the remaining slug hits labeled Unverified (`verified: false`).
      final unverified = topHits
          .where((hit) => !verifiedSlugs.contains(hit.slug))
          .map(_hitToResult)
          .toList();
      return Right([...verified, ...unverified]);
    } catch (error) {
      return Left(ErrorHandler.fromException(error));
    }
  }

  @override
  FutureResult<List<SearchResultEntity>> hydrate(
    List<CorpusHitEntity> hits, {
    String query = '',
    int limit = Endpoint.corpusHydrateLimit,
    void Function(SearchProgressEntity)? onProgress,
    CancellationToken? cancel,
  }) async {
    final terms = termsOf(query);
    final candidates = hits.take(limit).toList();
    final results = <SearchResultEntity>[];
    var done = 0;
    var errors = 0;
    final throttler = ProgressThrottler();

    await runWorkerPool(
      items: candidates,
      workers: Endpoint.deepWorkers,
      cancel: cancel,
      task: (hit) async {
        cancel?.throwIfCancelled();
        try {
          final articleResult = await _articles.fetch(
            target: hit.url,
            cancel: cancel,
          );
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
                creator: article.authors.join(', '),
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
        if (throttler.shouldEmit(force: done >= candidates.length)) {
          onProgress?.call(
            SearchProgressEntity(
              done: done,
              total: candidates.length,
              hits: results.length,
              errors: errors,
            ),
          );
        }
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
    verified: false,
  );
}
