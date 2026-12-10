import 'dart:io';
import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fread/core/networks/api_client.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/storage/app_preferences.dart';
import 'package:fread/core/storage/article_file_store.dart';
import 'package:fread/core/storage/corpus_cache_store.dart';
import 'package:fread/core/storage/library_store.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/domain/entities/article/article_entities.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/feed/feed_entities.dart';
import 'package:fread/domain/entities/search/search_entities.dart';
import 'package:fread/domain/entities/settings/settings_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/repositories/article/article_repository.dart';
import 'package:fread/domain/repositories/feed/feed_repository.dart';
import 'package:fread/infrastructure/datasources/feed/feed_remote_data_source.dart';
import 'package:fread/infrastructure/repositories/corpus/corpus_repository_impl.dart';
import 'package:fread/infrastructure/repositories/feed/feed_repository_impl.dart';
import 'package:fread/infrastructure/repositories/search/search_repository_impl.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockApiClient extends Mock implements ApiClient {}

class _MockFeedRemote extends Mock implements FeedRemoteDataSource {}

class _MockFeedRepo extends Mock implements FeedRepository {}

class _MockArticleRepo extends Mock implements ArticleRepository {}

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('fread_test_');
    SharedPreferences.setMockInitialValues({});
  });

  tearDown(() async {
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  group('AppPreferences', () {
    test('recovers safely from corrupt JSON and unknown preferredMirrorId', () async {
      SharedPreferences.setMockInitialValues({
        PrefsKeys.settings: '{corrupt-json',
        PrefsKeys.reader: '{also-corrupt',
      });
      final prefs = await AppPreferences.create();
      expect(prefs.readSettings().preferredMirrorId, isNull);
      expect(prefs.readReader().fontSize, 17.0);

      await prefs.writeSettings(
        const AppSettingsEntity(
          preferredMirrorId: 'nonexistent-mirror',
          cacheBudgetMb: 5000,
        ),
      );
      final normalized = prefs.readSettings();
      expect(normalized.preferredMirrorId, isNull);
      expect(normalized.cacheBudgetMb, 1000);
    });
  });

  group('ArticleFileStore & LibraryStore', () {
    test('downloads article with schema 1, spliced body.md, local images and idempotent skip', () async {
      final api = _MockApiClient();
      var imageCalls = 0;
      when(
        () => api.getBytes(
          any(),
          timeout: any(named: 'timeout'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        imageCalls++;
        return Right(Uint8List.fromList([0xFF, 0xD8, 0xFF, 0xE0]));
      });

      final store = ArticleFileStore(apiClient: api, rootOverride: tempDir);
      final now = DateTime.now().toUtc();
      final article = ArticleEntity(
        slug: 'dev/offline-test-123456',
        title: 'Offline Test Article',
        authors: const ['Nadia'],
        url: 'https://medium.com/@dev/offline-test-123456?utm_source=x#top',
        freediumUrl: 'https://freedium-mirror.cfd/dev/offline-test-123456',
        fetchedAt: now,
        markdown: 'Opening sentence here.\n\nSecond paragraph.',
        html: '<p>Opening sentence here.</p><img src="https://miro.medium.com/v2/resize:fit:700/pic.jpg" />',
        images: const [
          ArticleImageEntity(
            url: 'https://miro.medium.com/v2/resize:fit:700/pic.jpg',
            fullUrl: 'https://miro.medium.com/v2/pic.jpg',
            alt: 'Diagram',
            caption: 'Caption 1',
            anchor: 'Opening sentence here.',
          ),
        ],
      );

      final result = await store.download(article);
      expect(result.downloadedImages, 1);
      expect(result.failedImages, 0);
      expect(result.article.imageCount, 1);
      expect(result.article.sizeBytes, greaterThan(0));
      expect(imageCalls, 1);

      // Verify files written cleanly with no .tmp leftovers.
      final dir = Directory(result.article.directory);
      expect(File('${dir.path}/article.json').existsSync(), isTrue);
      expect(File('${dir.path}/body.md').existsSync(), isTrue);
      expect(File('${dir.path}/body.html').existsSync(), isTrue);
      expect(
        dir.listSync(recursive: true).where((f) => f.path.endsWith('.tmp')),
        isEmpty,
      );

      final bodyMd = File('${dir.path}/body.md').readAsStringSync();
      expect(bodyMd, contains('![Caption 1](images/000-pic.jpg)'));

      // Reload resolves relative localPath to absolute path.
      final reloaded = await store.readOfflineBySlug(article.slug);
      expect(reloaded, isNotNull);
      expect(reloaded!.images.first.localPath, contains('${dir.path}/images/000-pic.jpg'));

      // Re-downloading same article skips already-present local image (idempotent).
      await store.download(article);
      expect(imageCalls, 1);
    });

    test('evictToBudget evicts oldest non-favorite LRU and never evicts favorites', () async {
      final api = _MockApiClient();
      when(
        () => api.getBytes(
          any(),
          timeout: any(named: 'timeout'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => Right(Uint8List(4096)));

      final prefs = await AppPreferences.create();
      final files = ArticleFileStore(apiClient: api, rootOverride: tempDir);
      final library = LibraryStore(prefs: prefs, files: files);
      final now = DateTime.now().toUtc();

      final favArticle = ArticleEntity(
        slug: 'fav-article',
        title: 'Favorite',
        url: 'https://medium.com/@a/fav-article',
        freediumUrl: 'https://freedium-mirror.cfd/fav-article',
        fetchedAt: now,
        markdown: 'A' * 4000,
        html: '<p>${'A' * 4000}</p>',
      );
      final oldNonFav = ArticleEntity(
        slug: 'old-non-fav',
        title: 'Old Non Favorite',
        url: 'https://medium.com/@a/old-non-fav',
        freediumUrl: 'https://freedium-mirror.cfd/old-non-fav',
        fetchedAt: now,
        markdown: 'B' * 4000,
        html: '<p>${'B' * 4000}</p>',
      );

      await files.download(favArticle);
      await files.download(oldNonFav);
      await library.toggleFavorite(
        const ArticleCardEntity(
          slug: 'fav-article',
          title: 'Favorite',
          url: 'https://medium.com/@a/fav-article',
        ),
      );

      // Force tiny budget of 1 byte so non-favorite gets evicted while favorite stays.
      final evicted = await files.evictToBudget(
        budgetBytes: 1,
        favoriteSlugs: await library.favoriteSlugs(),
      );
      expect(evicted, 1);
      final remaining = await files.listOffline();
      expect(remaining.map((e) => e.slug), ['fav-article']);
    });
  });

  group('FeedRepositoryImpl (3-tier cache & stale-promotion fix)', () {
    test('uses memory TTL, disk TTL, and never promotes expired disk snapshot to fresh memory', () async {
      final api = _MockApiClient();
      final remote = _MockFeedRemote();
      final files = ArticleFileStore(apiClient: api, rootOverride: tempDir);
      final homeHtml = File('test/fixtures/home.html').readAsStringSync();

      var remoteCalls = 0;
      when(() => remote.fetchHome()).thenAnswer((_) async {
        remoteCalls++;
        return Right(homeHtml);
      });

      final repo = FeedRepositoryImpl(remote: remote, files: files);

      // First fetch hits remote.
      final first = await repo.fetchSnapshot();
      expect(first.isRight(), isTrue);
      expect(remoteCalls, 1);

      // Second fetch hits 60s memory cache (no remote call).
      final second = await repo.fetchSnapshot();
      expect(second.isRight(), isTrue);
      expect(remoteCalls, 1);

      // Write an EXPIRED disk snapshot (2 hours old) and create fresh repo instance.
      final staleSnap = FeedSnapshotEntity(
        items: const [
          ArticleCardEntity(slug: 'stale-1', title: 'Stale', url: 'u1'),
        ],
        fetchedAt: DateTime.now().toUtc().subtract(const Duration(hours: 2)),
      );
      await files.writeFeedSnapshot(staleSnap);

      final repo2 = FeedRepositoryImpl(remote: remote, files: files);
      // Reading cached snapshot returns the stale disk snapshot for fallback...
      final cached = await repo2.readCachedSnapshot();
      expect(cached.valueOrNull?.items.first.slug, 'stale-1');

      // ...but MUST NOT have promoted it into fresh memory TTL, so fetchSnapshot hits remote!
      final fresh = await repo2.fetchSnapshot();
      expect(fresh.isRight(), isTrue);
      expect(remoteCalls, 2);
    });
  });

  group('CorpusCacheStore & CorpusRepositoryImpl', () {
    test('caches historical sitemaps immutably and scans/hydrates results', () async {
      final indexXml = File('test/fixtures/sitemap_index.xml').readAsStringSync();
      final dayXml = File('test/fixtures/sitemap_day.xml').readAsStringSync();

      final api = _MockApiClient();
      var dayFetches = 0;
      when(
        () => api.getText(
          any(),
          timeout: any(named: 'timeout'),
          headers: any(named: 'headers'),
          expectMarkup: any(named: 'expectMarkup'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        final url = invocation.positionalArguments.first as String;
        if (url.contains('sitemap.xml')) return Right(indexXml);
        dayFetches++;
        return Right(dayXml);
      });

      final store = CorpusCacheStore(apiClient: api, rootOverride: tempDir);
      final entries = await store.index();
      expect(entries, hasLength(4));

      // Fetch a historical day (2025-06-15) once -> hits network.
      final urls1 = await store.dayUrls(entries.first);
      expect(urls1, hasLength(4));
      expect(dayFetches, 1);

      // Backdate file mtime by 3 days -> historical immutability must NOT re-fetch!
      final cachedFile = File('${tempDir.path}/sitemaps/${entries.first.filename}');
      await cachedFile.setLastModified(
        DateTime.now().subtract(const Duration(days: 3)),
      );
      final urls2 = await store.dayUrls(entries.first);
      expect(urls2, hasLength(4));
      expect(dayFetches, 1);

      // CorpusRepositoryImpl.scan finds "flutter" and falls back to unverified when hydrate fails.
      final articles = _MockArticleRepo();
      when(
        () => articles.fetch(
          target: any(named: 'target'),
          mirrorId: any(named: 'mirrorId'),
          refresh: any(named: 'refresh'),
          cancel: any(named: 'cancel'),
        ),
      ).thenAnswer(
        (_) async => const Left(
          Failure(code: ErrorCode.mirrorUnavailable, message: 'down'),
        ),
      );

      final corpusRepo = CorpusRepositoryImpl(
        cache: store,
        articles: articles,
      );
      final scanRes = await corpusRepo.scan(
        const SearchCriteriaEntity(
          query: 'flutter',
          mode: SearchMode.corpus,
          corpusMaxResults: 10,
        ),
      );
      expect(scanRes.isRight(), isTrue);
      final items = scanRes.valueOrNull!;
      expect(items, isNotEmpty);
      expect(items.first.card.source, ArticleSource.corpus);
      expect(items.first.verified, isFalse);
    });

    test('scans multi-batch (>2000 URLs) sitemaps cleanly without isolate churn', () async {
      final indexXml = File('test/fixtures/sitemap_index.xml').readAsStringSync();
      final locs = [
        for (var i = 0; i < 2400; i++)
          '<url><loc>https://medium.com/@u$i/unrelated-post-$i-abc123def</loc></url>',
        '<url><loc>https://medium.com/@dev/myflutter-not-word-abc123def</loc></url>',
        '<url><loc>https://medium.com/@dev/building-%66lutter-widgets-abc123def</loc></url>',
        '<url><loc>https://medium.com/@dev/flutter-architecture-guide-abc123def</loc></url>',
      ].join('\n');
      final bigDayXml =
          '<?xml version="1.0" encoding="UTF-8"?>\n<urlset>$locs</urlset>';

      final api = _MockApiClient();
      when(
        () => api.getText(
          any(),
          timeout: any(named: 'timeout'),
          headers: any(named: 'headers'),
          expectMarkup: any(named: 'expectMarkup'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        final url = invocation.positionalArguments.first as String;
        if (url.contains('sitemap.xml')) return Right(indexXml);
        return Right(bigDayXml);
      });

      final articles = _MockArticleRepo();
      when(
        () => articles.fetch(
          target: any(named: 'target'),
          mirrorId: any(named: 'mirrorId'),
          refresh: any(named: 'refresh'),
          cancel: any(named: 'cancel'),
        ),
      ).thenAnswer(
        (_) async => const Left(
          Failure(code: ErrorCode.mirrorUnavailable, message: 'down'),
        ),
      );

      final store = CorpusCacheStore(apiClient: api, rootOverride: tempDir);
      final corpusRepo = CorpusRepositoryImpl(
        cache: store,
        articles: articles,
      );
      final scanRes = await corpusRepo.scan(
        const SearchCriteriaEntity(
          query: 'flutter',
          mode: SearchMode.corpus,
          corpusMaxResults: 10,
          hydrateLimit: 0,
        ),
      );
      expect(scanRes.isRight(), isTrue);
      final items = scanRes.valueOrNull!;
      expect(items, hasLength(2));
      expect(
        items.map((e) => e.card.originalUrl).toSet(),
        equals({
          'https://medium.com/@dev/flutter-architecture-guide-abc123def',
          'https://medium.com/@dev/building-%66lutter-widgets-abc123def',
        }),
      );
    });
  });

  group('SearchRepositoryImpl', () {
    test('caches RSS for 120s and scores deep search as hits*2 + quickScore with cancel support', () async {
      final rssXml = File('test/fixtures/rss.xml').readAsStringSync();
      final feed = _MockFeedRepo();
      final articles = _MockArticleRepo();
      final api = _MockApiClient();

      when(() => feed.fetchSnapshot(refresh: any(named: 'refresh'))).thenAnswer(
        (_) async => Right(
          FeedSnapshotEntity(
            items: const [
              ArticleCardEntity(
                slug: 'flutter-dev/building-reliable-flutter-apps-1a2b3c4d5e6f',
                title: 'Building Reliable Flutter Apps',
                url: 'https://freedium-mirror.cfd/flutter-dev/building-reliable-flutter-apps-1a2b3c4d5e6f',
                excerpt: 'Flutter offline cache',
              ),
            ],
            fetchedAt: DateTime.now().toUtc(),
          ),
        ),
      );

      var rssCalls = 0;
      when(
        () => api.getText(
          any(),
          timeout: any(named: 'timeout'),
          headers: any(named: 'headers'),
          expectMarkup: any(named: 'expectMarkup'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        rssCalls++;
        return Right(rssXml);
      });

      when(
        () => articles.fetch(
          target: any(named: 'target'),
          mirrorId: any(named: 'mirrorId'),
          refresh: any(named: 'refresh'),
          cancel: any(named: 'cancel'),
        ),
      ).thenAnswer(
        (_) async => Right(
          ArticleEntity(
            slug: 'flutter-dev/building-reliable-flutter-apps-1a2b3c4d5e6f',
            title: 'Building Reliable Flutter Apps',
            freediumUrl: 'https://freedium-mirror.cfd/flutter-dev/building-reliable-flutter-apps-1a2b3c4d5e6f',
            fetchedAt: DateTime.now().toUtc(),
            markdown: 'Flutter is great. Flutter builds fast UIs. Flutter rocks.',
          ),
        ),
      );

      final repo = SearchRepositoryImpl(
        feed: feed,
        articles: articles,
        api: api,
      );

      final q1 = await repo.quick(const SearchCriteriaEntity(query: 'flutter'));
      expect(q1.valueOrNull, hasLength(1));
      expect(rssCalls, 1);

      // Second quick search reuses 120s RSS cache.
      await repo.quick(const SearchCriteriaEntity(query: 'dart'));
      expect(rssCalls, 1);

      // Deep search counts body occurrences (`hits * 2 + quickScore`).
      final deep = await repo.deep(
        const SearchCriteriaEntity(query: 'flutter', mode: SearchMode.deep),
      );
      expect(deep.isRight(), isTrue);
      final hit = deep.valueOrNull!.first;
      expect(hit.matchKind, SearchMatchKind.body);
      expect(hit.score, greaterThan(q1.valueOrNull!.first.score));

      // Pre-cancelled token returns cleanly without throwing.
      final token = CancellationToken()..cancel();
      final cancelled = await repo.deep(
        const SearchCriteriaEntity(query: 'flutter', mode: SearchMode.deep),
        cancel: token,
      );
      expect(cancelled.isRight(), isTrue);
    });
  });
}
