import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fread/application/cubits/article/article_cubit.dart';
import 'package:fread/application/cubits/feed/feed_cubit.dart';
import 'package:fread/application/cubits/library/library_cubit.dart';
import 'package:fread/application/cubits/mirror/mirror_cubit.dart';
import 'package:fread/application/cubits/search/search_cubit.dart';
import 'package:fread/application/cubits/share/share_intake_cubit.dart';
import 'package:fread/application/cubits/unlock/unlock_cubit.dart';
import 'package:fread/application/states/app/app_states.dart';
import 'package:fread/application/states/article/article_states.dart';
import 'package:fread/application/states/feed/feed_states.dart';
import 'package:fread/application/states/library/library_states.dart';
import 'package:fread/application/states/search/search_states.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/storage/app_preferences.dart';
import 'package:fread/domain/entities/article/article_entities.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/feed/feed_entities.dart';
import 'package:fread/domain/entities/library/download_models.dart';
import 'package:fread/domain/entities/library/library_entities.dart';
import 'package:fread/domain/entities/search/search_entities.dart';
import 'package:fread/domain/entities/settings/settings_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/repositories/article/article_repository.dart';
import 'package:fread/domain/repositories/corpus/corpus_repository.dart';
import 'package:fread/domain/repositories/feed/feed_repository.dart';
import 'package:fread/domain/repositories/library/library_repository.dart';
import 'package:fread/domain/repositories/mirror/mirror_repository.dart';
import 'package:fread/domain/repositories/search/search_repository.dart';
import 'package:fread/domain/repositories/settings/settings_repository.dart';
import 'package:fread/domain/services/mirror_resolver.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockFeedRepo extends Mock implements FeedRepository {}

class _MockArticleRepo extends Mock implements ArticleRepository {}

class _MockLibraryRepo extends Mock implements LibraryRepository {}

class _MockSearchRepo extends Mock implements SearchRepository {}

class _MockCorpusRepo extends Mock implements CorpusRepository {}

class _MockMirrorRepo extends Mock implements MirrorRepository {}

class _MockSettingsRepo extends Mock implements SettingsRepository {}

ArticleEntity _sampleArticle({
  String slug = 'dev/post',
  String title = 'Sample',
  String markdown = 'Body text',
}) => ArticleEntity(
  slug: slug,
  title: title,
  freediumUrl: 'https://freedium-mirror.cfd/$slug',
  fetchedAt: DateTime.utc(2026, 12, 10),
  markdown: markdown,
);

void main() {
  setUpAll(() {
    registerFallbackValue(FeedFilter.latest);
    registerFallbackValue(
      const ArticleCardEntity(slug: 's', title: 't', url: 'u'),
    );
    registerFallbackValue(
      HistoryEntryEntity(
        slug: 's',
        title: 't',
        url: 'u',
        readAt: DateTime.utc(2026, 12, 10),
      ),
    );
    registerFallbackValue(const SearchCriteriaEntity(query: 'q'));
    registerFallbackValue(const AppSettingsEntity());
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('FeedCubit', () {
    test('loads feed, switches filter, and ignores stale responses via generation guard', () async {
      final repo = _MockFeedRepo();
      final slowLatest = Completer<Either<Failure, FeedViewEntity>>();

      when(
        () => repo.loadView(
          filter: FeedFilter.latest,
          refresh: any(named: 'refresh'),
        ),
      ).thenAnswer((_) => slowLatest.future);

      when(
        () => repo.loadView(
          filter: FeedFilter.trending,
          refresh: any(named: 'refresh'),
        ),
      ).thenAnswer(
        (_) async => const Right(
          FeedViewEntity(
            filter: FeedFilter.trending,
            cards: [
              ArticleCardEntity(slug: 'trend-1', title: 'Trending', url: 'u1'),
            ],
            page: 1,
            hasNext: false,
          ),
        ),
      );

      final cubit = FeedCubit(repo);
      final firstLoad = cubit.load();
      await cubit.setFilter(FeedFilter.trending);

      // Complete the older slowLatest call; generation guard MUST ignore it.
      slowLatest.complete(
        const Right(
          FeedViewEntity(
            filter: FeedFilter.latest,
            cards: [
              ArticleCardEntity(slug: 'stale-1', title: 'Stale', url: 'u0'),
            ],
            page: 1,
            hasNext: false,
          ),
        ),
      );
      await firstLoad;

      cubit.state.maybeWhen(
        loaded: (data) {
          expect(data.filter, FeedFilter.trending);
          expect(data.cards.first.slug, 'trend-1');
        },
        orElse: () => fail('Expected loaded state, got ${cubit.state}'),
      );
      await cubit.close();
    });

    test('emits offline state when network fails and disk cache exists', () async {
      final repo = _MockFeedRepo();
      when(
        () => repo.loadView(
          filter: any(named: 'filter'),
          refresh: any(named: 'refresh'),
        ),
      ).thenAnswer(
        (_) async => const Left(
          Failure(code: ErrorCode.networkError, message: 'offline'),
        ),
      );
      when(() => repo.readCachedSnapshot()).thenAnswer(
        (_) async => Right(
          FeedSnapshotEntity(
            items: const [
              ArticleCardEntity(slug: 'cached-1', title: 'Cached', url: 'u1'),
            ],
            fetchedAt: DateTime.now().toUtc(),
          ),
        ),
      );

      final cubit = FeedCubit(repo);
      await cubit.load();
      expect(
        cubit.state.maybeWhen(
          offline: (data, _) => data.usingCache,
          orElse: () => false,
        ),
        isTrue,
      );
      await cubit.close();
    });
  });

  group('ArticleCubit', () {
    late _MockArticleRepo articles;
    late _MockLibraryRepo library;

    setUp(() {
      articles = _MockArticleRepo();
      library = _MockLibraryRepo();
      when(() => library.isFavorite(any())).thenAnswer((_) async => false);
      when(() => library.history()).thenAnswer((_) async => const Right([]));
      when(() => library.recordHistory(any()))
          .thenAnswer((_) async => const Right(unit));
      when(() => articles.getOfflineMeta(any()))
          .thenAnswer((_) async => const Right(null));
      when(() => library.touchOfflineOpened(any())).thenAnswer((_) async {});
    });

    test('offlineOnly reads from disk and makes ZERO network calls', () async {
      when(() => articles.readOffline('dev/saved')).thenAnswer(
        (_) async => Right(
          _sampleArticle(
            slug: 'dev/saved',
            title: 'Saved Offline',
            markdown: 'Offline text',
          ),
        ),
      );

      final cubit = ArticleCubit(articles: articles, library: library);
      await cubit.load(target: 'dev/saved', offlineOnly: true);

      verifyNever(
        () => articles.fetch(
          target: any(named: 'target'),
          mirrorId: any(named: 'mirrorId'),
          refresh: any(named: 'refresh'),
          cancel: any(named: 'cancel'),
        ),
      );
      expect(
        cubit.state.maybeWhen(
          offline: (data) => data.article?.title == 'Saved Offline',
          orElse: () => false,
        ),
        isTrue,
      );
      await cubit.close();
    });

    test('auto-falls back across native mirrors when preferred mirror fails', () async {
      var attempt = 0;
      when(
        () => articles.fetch(
          target: any(named: 'target'),
          mirrorId: any(named: 'mirrorId'),
          refresh: any(named: 'refresh'),
          cancel: any(named: 'cancel'),
        ),
      ).thenAnswer((_) async {
        attempt++;
        if (attempt == 1) {
          return const Left(
            Failure(code: ErrorCode.mirrorUnavailable, message: '503'),
          );
        }
        return Right(
          _sampleArticle(title: 'Fallback Success', markdown: 'From mirror 2'),
        );
      });

      final cubit = ArticleCubit(
        articles: articles,
        library: library,
        resolver: MirrorResolver(autoFallback: true),
      );
      await cubit.load(target: 'https://medium.com/@dev/post');

      expect(attempt, 2);
      expect(
        cubit.state.maybeWhen(
          loaded: (data) => data.article?.title == 'Fallback Success',
          orElse: () => false,
        ),
        isTrue,
      );
      await cubit.close();
    });

    test('starts 429 countdown when rateLimited and allows tryAnotherMirror from failure state', () async {
      when(
        () => articles.fetch(
          target: any(named: 'target'),
          mirrorId: any(named: 'mirrorId'),
          refresh: any(named: 'refresh'),
          cancel: any(named: 'cancel'),
        ),
      ).thenAnswer(
        (_) async => const Left(
          Failure(code: ErrorCode.rateLimited, message: '429', statusCode: 429),
        ),
      );
      when(() => articles.readOffline(any()))
          .thenAnswer((_) async => const Right(null));

      final cubit = ArticleCubit(
        articles: articles,
        library: library,
        resolver: MirrorResolver(autoFallback: false),
      );
      await cubit.load(target: 'https://medium.com/@dev/rate-limited');

      cubit.state.maybeWhen(
        failure: (failure, data) {
          expect(failure.code, ErrorCode.rateLimited);
          expect(data.rateLimitSecondsRemaining, greaterThan(0));
          expect(data.canTryAnotherMirror, isTrue);
        },
        orElse: () => fail('Expected failure state'),
      );

      // Switch to another mirror directly from failure state.
      when(
        () => articles.fetch(
          target: any(named: 'target'),
          mirrorId: any(named: 'mirrorId'),
          refresh: any(named: 'refresh'),
          cancel: any(named: 'cancel'),
        ),
      ).thenAnswer(
        (_) async => Right(
          _sampleArticle(slug: 'dev/rate-limited', title: 'Mirror 2'),
        ),
      );

      await cubit.tryAnotherMirror();
      expect(
        cubit.state.maybeWhen(
          loaded: (data) => data.article?.title == 'Mirror 2',
          orElse: () => false,
        ),
        isTrue,
      );
      await cubit.close();
    });
  });

  group('SearchCubit', () {
    test('quick search completes and deep search cancel preserves partial results', () async {
      final searchRepo = _MockSearchRepo();
      final corpusRepo = _MockCorpusRepo();
      final prefs = await AppPreferences.create();

      when(() => searchRepo.quick(any())).thenAnswer(
        (_) async => const Right([
          SearchResultEntity(
            card: ArticleCardEntity(slug: 'a', title: 'Flutter', url: 'u1'),
            score: 10,
            snippet: 'Flutter',
          ),
        ]),
      );

      final cubit = SearchCubit(
        search: searchRepo,
        corpus: corpusRepo,
        prefs: prefs,
      );
      cubit.setQuery('flutter');
      await cubit.quickSearch();
      expect(
        cubit.state.maybeWhen(
          completed: (data) => data.results.length == 1 && data.history.isEmpty,
          orElse: () => false,
        ),
        isTrue,
      );

      // Explicit record or submit records the query cleanly in history.
      cubit.recordCurrentQuery();
      expect(
        cubit.state.maybeWhen(
          completed: (data) => data.history,
          orElse: () => const <String>[],
        ),
        ['flutter'],
      );

      // Cancel a running deep search -> emits cancelled with isPartial: true.
      final deepCompleter = Completer<Either<Failure, List<SearchResultEntity>>>();
      when(
        () => searchRepo.deep(
          any(),
          onProgress: any(named: 'onProgress'),
          cancel: any(named: 'cancel'),
        ),
      ).thenAnswer((_) => deepCompleter.future);

      cubit.setMode(SearchMode.deep);
      final deepFuture = cubit.submit();
      cubit.cancel();
      deepCompleter.complete(const Right([]));
      await deepFuture;

      expect(
        cubit.state.maybeWhen(
          cancelled: (data) => data.isPartial,
          orElse: () => false,
        ),
        isTrue,
      );
      await cubit.close();
    });
  });

  group('LibraryCubit', () {
    test('loads favorites, offline, history, storage stats and switches history filters', () async {
      final repo = _MockLibraryRepo();
      when(() => repo.favorites()).thenAnswer(
        (_) async => Right([
          FavoriteEntity(
            card: const ArticleCardEntity(slug: 'f1', title: 'Fav 1', url: 'u1'),
            savedAt: DateTime.utc(2026, 12, 10),
          ),
        ]),
      );
      when(() => repo.offline()).thenAnswer((_) async => const Right([]));
      when(() => repo.history()).thenAnswer(
        (_) async => Right([
          HistoryEntryEntity(
            slug: 'h1',
            title: 'Recent Read',
            url: 'u2',
            readAt: DateTime.utc(2026, 12, 10),
            progress: 0.5,
          ),
          HistoryEntryEntity(
            slug: 'h2',
            title: 'Done Read',
            url: 'u3',
            readAt: DateTime.utc(2026, 11, 1),
            progress: 0.98,
          ),
        ]),
      );
      when(() => repo.storageStats()).thenAnswer(
        (_) async => const Right(
          StorageStats(articlesBytes: 1024, imagesBytes: 2048),
        ),
      );

      final cubit = LibraryCubit(repo);
      await cubit.load();
      cubit.setHistoryFilter(HistoryFilter.week);

      cubit.state.maybeWhen(
        loaded: (data) {
          expect(data.favorites, hasLength(1));
          expect(data.historyFilter, HistoryFilter.week);
          expect(data.storageStats.totalBytes, 3072);
        },
        orElse: () => fail('Expected loaded state'),
      );
      await cubit.close();
    });
  });

  group('ShareIntakeCubit & UnlockCubit & MirrorCubit', () {
    test('ShareIntakeCubit dedupes launch intent via lastSharedUrl and flags non-Medium URLs as invalid', () async {
      final prefs = await AppPreferences.create();
      final cubit = ShareIntakeCubit(prefs: prefs);

      await cubit.handleShare('https://example.com/random-page');
      expect(
        cubit.state.maybeWhen(invalid: (_) => true, orElse: () => false),
        isTrue,
      );

      await cubit.handleShare(
        'Read this https://medium.com/@dev/flutter-post-123456?utm_source=x',
        fromLaunchIntent: true,
      );
      expect(
        cubit.state.maybeWhen(
          pending: (url, _) => url == 'https://medium.com/@dev/flutter-post-123456',
          orElse: () => false,
        ),
        isTrue,
      );

      await cubit.consume();
      // Duplicate cold-launch delivery of the exact same URL MUST be ignored.
      await cubit.handleShare(
        'https://medium.com/@dev/flutter-post-123456',
        fromLaunchIntent: true,
      );
      expect(
        cubit.state.maybeWhen(none: () => true, orElse: () => false),
        isTrue,
      );
      await cubit.close();
    });

    test('UnlockCubit accepts Medium URLs/slugs and rejects non-Medium URLs and mailto:', () {
      final cubit = UnlockCubit(resolver: MirrorResolver());

      expect(cubit.validate('https://medium.com/@dev/post-123'), isNotNull);
      expect(
        cubit.state.maybeWhen(valid: (_, _) => true, orElse: () => false),
        isTrue,
      );

      expect(cubit.validate('https://example.com/not-medium'), isNull);
      expect(
        cubit.state.maybeWhen(error: (_) => true, orElse: () => false),
        isTrue,
      );

      expect(cubit.validate('mailto:foo@bar.com'), isNull);
      expect(
        cubit.state.maybeWhen(error: (_) => true, orElse: () => false),
        isTrue,
      );
      cubit.close();
    });

    test('MirrorCubit syncs autoFallback directly into MirrorResolver', () async {
      final mirrors = _MockMirrorRepo();
      final settings = _MockSettingsRepo();
      final resolver = MirrorResolver(autoFallback: true);

      when(() => mirrors.health()).thenAnswer((_) async => const []);
      when(() => settings.load())
          .thenAnswer((_) async => const Right(AppSettingsEntity(autoFallback: true)));
      when(() => settings.save(any()))
          .thenAnswer((_) async => const Right(unit));

      AppSettingsEntity? callbackSettings;
      final cubit = MirrorCubit(
        mirrors: mirrors,
        settings: settings,
        resolver: resolver,
        onSettingsUpdated: (s) => callbackSettings = s,
      );
      await cubit.load();
      await cubit.setAutoFallback(false);

      expect(resolver.autoFallback, isFalse);
      expect(callbackSettings?.autoFallback, isFalse);
      await cubit.close();
    });
  });
}
