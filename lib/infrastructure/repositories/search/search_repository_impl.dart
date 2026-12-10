import 'package:dartz/dartz.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/networks/api_client.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/parsing/rss_parser.dart';
import 'package:fread/core/parsing/search_ranker.dart';
import 'package:fread/core/parsing/url_normalizer.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/core/utils/worker_pool.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/feed/feed_entities.dart';
import 'package:fread/domain/entities/search/search_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/repositories/article/article_repository.dart';
import 'package:fread/domain/repositories/feed/feed_repository.dart';
import 'package:fread/domain/repositories/search/search_repository.dart';

class SearchRepositoryImpl implements SearchRepository {
  SearchRepositoryImpl({
    required this._feed,
    required this._articles,
    required this._api,
    String? baseUrl,
  }) : _baseUrl = baseUrl ?? Endpoint.mirrorBase;

  final FeedRepository _feed;
  final ArticleRepository _articles;
  final ApiClient _api;
  final String _baseUrl;

  List<ArticleCardEntity>? _rssCache;
  DateTime? _rssFetchedAt;

  @override
  FutureResult<List<SearchResultEntity>> quick(
    SearchCriteriaEntity criteria,
  ) async {
    final query = criteria.query.trim();
    if (query.isEmpty) return const Right([]);

    final cardsResult = await _collectCards();
    final failure = cardsResult.failureOrNull;
    if (failure != null) return Left(failure);

    final ranked = searchCards(cardsResult.valueOrNull ?? const [], query);
    return Right(_toResults(ranked, query));
  }

  @override
  FutureResult<List<SearchResultEntity>> deep(
    SearchCriteriaEntity criteria, {
    void Function(SearchProgressEntity)? onProgress,
    CancellationToken? cancel,
  }) async {
    final query = criteria.query.trim();
    if (query.isEmpty) return const Right([]);
    final terms = termsOf(query);

    final cardsResult = await _collectCards();
    final failure = cardsResult.failureOrNull;
    if (failure != null) return Left(failure);
    final cards = cardsResult.valueOrNull ?? const <ArticleCardEntity>[];
    final local = searchCards(cards, query);
    final localScores = {
      for (final entry in local) entry.card.slug: entry.score,
    };

    // Spec (`FEATURES.md §10`): scan top `deepLimit` from quick results,
    // falling back to first `deepLimit` feed cards when quick is empty.
    final limit = criteria.deepLimit.clamp(1, Endpoint.deepLimit);
    final candidates = local.isNotEmpty
        ? local.take(limit).map((e) => e.card).toList()
        : cards.take(limit).toList();

    final results = <String, SearchResultEntity>{};
    for (final entry in local) {
      results[entry.card.slug] = SearchResultEntity(
        card: entry.card,
        score: entry.score,
        matchKind: matchKindOf(entry.card, query),
        snippet: entry.card.excerpt,
        isPartial: false,
      );
    }

    var done = 0;
    var index = 0;
    final total = candidates.length;
    final workers = criteria.workers.clamp(1, Endpoint.deepWorkers);
    final throttler = ProgressThrottler();

    Future<void> worker() async {
      while (true) {
        if (cancel?.isCancelled ?? false) return;
        final current = index;
        if (current >= candidates.length) return;
        index = current + 1;
        final card = candidates[current];
        try {
          final articleResult = await _articles.fetch(
            target: card.url,
            cancel: cancel,
          );
          if (cancel?.isCancelled ?? false) return;
          final article = articleResult.valueOrNull;
          if (article != null) {
            final haystack = '${article.title}\n${article.markdown}';
            if (matchesTerms(haystack, terms)) {
              final hits = bodyScore(haystack, terms);
              // Exact spec formula: `hits * 2 + quickScore` (`PARSER_SPEC §9`).
              final score = hits * 2 + (localScores[card.slug] ?? 0);
              results[card.slug] = SearchResultEntity(
                card: card.copyWith(title: article.title),
                score: score,
                matchKind: SearchMatchKind.body,
                snippet: snippetFor(article.markdown, terms),
              );
            }
          }
        } catch (_) {
          // A single article failure must not abort the scan.
        }
        done++;
        if (throttler.shouldEmit(force: done >= total)) {
          onProgress?.call(
            SearchProgressEntity(
              done: done,
              total: total,
              hits: results.length,
              currentTitle: card.title,
            ),
          );
        }
      }
    }

    await Future.wait(List.generate(workers, (_) => worker()));
    final wasCancelled = cancel?.isCancelled ?? false;
    final sorted =
        results.values
            .map(
              (item) => wasCancelled ? item.copyWith(isPartial: true) : item,
            )
            .toList()
          ..sort((a, b) => b.score.compareTo(a.score));
    return Right(sorted);
  }

  Future<Result<List<ArticleCardEntity>>> _collectCards() async {
    final cards = <ArticleCardEntity>[];
    final snapshot = await _feed.fetchSnapshot();
    final failure = snapshot.failureOrNull;
    snapshot.valueOrNull?.let((value) {
      cards.addAll(value.items);
      cards.addAll(value.randomItems);
    });

    final rssCards = await _fetchRssCached();
    cards.addAll(rssCards);

    if (cards.isEmpty && failure != null) return Left(failure);
    return Right(dedupeCards(cards));
  }

  Future<List<ArticleCardEntity>> _fetchRssCached() async {
    final now = DateTime.now();
    if (_rssCache != null &&
        _rssFetchedAt != null &&
        now.difference(_rssFetchedAt!) < Endpoint.rssMemoryTtl) {
      return _rssCache!;
    }
    final rss = await _api.getText(
      '${_baseUrl.replaceAll(RegExp(r'/+$'), '')}${Endpoint.rssPath}',
      timeout: const Duration(seconds: 20),
    );
    final rssText = rss.valueOrNull;
    if (rssText == null) return _rssCache ?? const [];
    try {
      final parsed = RssParser.parse(rssText, baseUrl: _baseUrl);
      _rssCache = parsed;
      _rssFetchedAt = now;
      return parsed;
    } catch (_) {
      // RSS is an enrichment only; failure never fails quick search.
      return _rssCache ?? const [];
    }
  }

  List<SearchResultEntity> _toResults(
    List<({ArticleCardEntity card, int score})> ranked,
    String query,
  ) => ranked
      .map(
        (entry) => SearchResultEntity(
          card: entry.card,
          score: entry.score,
          matchKind: matchKindOf(entry.card, query),
          snippet: entry.card.excerpt,
        ),
      )
      .toList();

  String canonicalMedium(String target) => UrlNormalizer.canonicalize(target);

  void clearRssCache() {
    _rssCache = null;
    _rssFetchedAt = null;
  }
}

extension _Let<T> on T {
  R let<R>(R Function(T value) transform) => transform(this);
}
