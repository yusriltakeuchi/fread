import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fread/application/cubits/corpus/corpus_cubit.dart';
import 'package:fread/application/cubits/settings/app_settings_cubit.dart';
import 'package:fread/application/cubits/settings/reader_settings_cubit.dart';
import 'package:fread/application/states/app/app_states.dart';
import 'package:fread/application/states/search/search_states.dart';
import 'package:fread/core/networks/api_client.dart';
import 'package:fread/core/networks/exceptions.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/storage/app_preferences.dart';
import 'package:fread/core/storage/article_file_store.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/core/utils/date_utils.dart';
import 'package:fread/core/utils/worker_pool.dart';
import 'package:fread/domain/entities/search/search_entities.dart';
import 'package:fread/domain/entities/settings/settings_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/repositories/corpus/corpus_repository.dart';
import 'package:fread/domain/repositories/settings/settings_repository.dart';
import 'package:fread/domain/services/mirror_resolver.dart';
import 'package:fread/infrastructure/datasources/article/article_remote_data_source.dart';
import 'package:fread/infrastructure/repositories/article/article_repository_impl.dart';
import 'package:fread/infrastructure/repositories/mirror/mirror_repository_impl.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockApiClient extends Mock implements ApiClient {}

class _MockArticleRemote extends Mock implements ArticleRemoteDataSource {}

class _MockCorpusRepo extends Mock implements CorpusRepository {}

class _MockSettingsRepo extends Mock implements SettingsRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const AppSettingsEntity());
    registerFallbackValue(const ReaderPreferencesEntity());
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('DateUtilsFread', () {
    test('formats readingMinutesLabel and daysLabel in EN and ID', () {
      expect(DateUtilsFread.readingMinutesLabel(0, locale: 'en'), '—');
      expect(DateUtilsFread.readingMinutesLabel(5, locale: 'en'), '5 min');
      expect(DateUtilsFread.readingMinutesLabel(5, locale: 'id'), '5 mnt');

      expect(DateUtilsFread.daysLabel(0, locale: 'en'), 'All');
      expect(DateUtilsFread.daysLabel(0, locale: 'id'), 'Semua');
      expect(DateUtilsFread.daysLabel(1, locale: 'en'), '1 day');
      expect(DateUtilsFread.daysLabel(7, locale: 'en'), '7 days');
      expect(DateUtilsFread.daysLabel(7, locale: 'id'), '7 hari');
    });

    test('formats relative time and ISO strings safely', () {
      final now = DateTime.now();
      expect(DateUtilsFread.relative(now, locale: 'en'), 'just now');
      expect(DateUtilsFread.relative(now, locale: 'id'), 'baru saja');
      expect(
        DateUtilsFread.relative(now.subtract(const Duration(minutes: 5)), locale: 'en'),
        '5m ago',
      );
      expect(
        DateUtilsFread.relative(now.subtract(const Duration(hours: 3)), locale: 'id'),
        '3 jam lalu',
      );
      expect(
        DateUtilsFread.relative(now.subtract(const Duration(days: 2)), locale: 'en'),
        '2d ago',
      );
      expect(DateUtilsFread.relative(null), '—');

      final utc = DateTime.utc(2026, 12, 10, 8, 30);
      expect(DateUtilsFread.parseIso(DateUtilsFread.iso(utc)), utc);
      expect(DateUtilsFread.parseIso(''), isNull);
    });
  });

  group('CancellationToken, WorkerPool & ProgressThrottler', () {
    test('CancellationToken notifies listeners immediately and throws when cancelled', () {
      var notified = 0;
      final token = CancellationToken();
      token.addListener(() => notified++);
      expect(token.isCancelled, isFalse);

      token.cancel();
      expect(token.isCancelled, isTrue);
      expect(notified, 1);

      // Adding a listener after cancellation invokes it immediately.
      token.addListener(() => notified++);
      expect(notified, 2);

      expect(() => token.throwIfCancelled(), throwsA(isA<CancelledException>()));
    });

    test('runWorkerPool processes items concurrently and stops early on cancellation', () async {
      final processed = <int>[];
      await runWorkerPool<int>(
        items: [1, 2, 3, 4, 5],
        workers: 2,
        task: (n) async => processed.add(n),
      );
      expect(processed..sort(), [1, 2, 3, 4, 5]);

      final token = CancellationToken()..cancel();
      final skipped = <int>[];
      await runWorkerPool<int>(
        items: [1, 2, 3],
        workers: 2,
        cancel: token,
        task: (n) async => skipped.add(n),
      );
      expect(skipped, isEmpty);
    });

    test('ProgressThrottler rate-limits intermediate ticks while allowing forced final emit', () {
      final throttler = ProgressThrottler(
        interval: const Duration(milliseconds: 200),
      );
      expect(throttler.shouldEmit(), isTrue);
      expect(throttler.shouldEmit(), isFalse);
      expect(throttler.shouldEmit(force: true), isTrue);
      throttler.reset();
      expect(throttler.shouldEmit(), isTrue);
    });
  });

  group('ArticleRepositoryImpl & MirrorRepositoryImpl', () {
    late Directory tempDir;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('fread_repo_test_');
    });

    tearDown(() async {
      if (tempDir.existsSync()) await tempDir.delete(recursive: true);
    });

    test('ArticleRepositoryImpl caches fetched article in LRU memory and reports mirror health', () async {
      final api = _MockApiClient();
      final remote = _MockArticleRemote();
      final files = ArticleFileStore(apiClient: api, rootOverride: tempDir);
      final resolver = MirrorResolver();
      final articleHtml = File('test/fixtures/article.html').readAsStringSync();

      var remoteCalls = 0;
      when(
        () => remote.fetchHtml(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        remoteCalls++;
        return Right(articleHtml);
      });

      final repo = ArticleRepositoryImpl(
        remote: remote,
        files: files,
        resolver: resolver,
      );

      final first = await repo.fetch(target: 'https://medium.com/@dev/sample-1');
      expect(first.isRight(), isTrue);
      expect(remoteCalls, 1);
      expect(resolver.healthFor('freedium').status, MirrorStatus.healthy);

      // Second fetch for same canonical URL hits memory LRU cache (no extra network call).
      final second = await repo.fetch(
        target: 'https://medium.com/@dev/sample-1?utm_source=test',
      );
      expect(second.isRight(), isTrue);
      expect(remoteCalls, 1);

      // Explicit refresh bypasses memory cache.
      final refreshed = await repo.fetch(
        target: 'https://medium.com/@dev/sample-1',
        refresh: true,
      );
      expect(refreshed.isRight(), isTrue);
      expect(remoteCalls, 2);
    });

    test('ArticleRepositoryImpl enriches SEO-slug title and subtitle from Medium RSS', () async {
      final api = _MockApiClient();
      final remote = _MockArticleRemote();
      final files = ArticleFileStore(apiClient: api, rootOverride: tempDir);
      final resolver = MirrorResolver();
      final freediumHtml = File('test/fixtures/article.html').readAsStringSync();

      const mediumRss = '''
<?xml version="1.0" encoding="UTF-8"?>
<rss version="2.0">
  <channel>
    <item>
      <title><![CDATA[20 design systems for Flutter]]></title>
      <description><![CDATA[<div class="medium-feed-item"><p class="medium-feed-snippet">The good, the beautiful, and the ugly</p></div>]]></description>
      <link>https://masimshahzad.medium.com/tesla-blind-xss-10-000-from-a-car-nickname-081e56efcad3?source=rss</link>
      <guid isPermaLink="false">https://medium.com/p/081e56efcad3</guid>
    </item>
  </channel>
</rss>
''';

      when(
        () => remote.fetchHtml(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => Right(freediumHtml));
      when(
        () => remote.fetchMediumFeed(
          'https://masimshahzad.medium.com/feed',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const Right(mediumRss));

      final repo = ArticleRepositoryImpl(
        remote: remote,
        files: files,
        resolver: resolver,
      );

      final result = await repo.fetch(
        target:
            'https://masimshahzad.medium.com/tesla-blind-xss-10-000-from-a-car-nickname-081e56efcad3',
      );
      expect(result.isRight(), isTrue);
      final article = result.valueOrNull!;
      expect(article.title, '20 design systems for Flutter');
      expect(article.subtitle, 'The good, the beautiful, and the ugly');
      expect(
        article.authorAvatars,
        ['https://freedium-mirror.cfd/img/medium/700/1*PFgvAdI_b_lLVHeRuBYRfw@2x.jpeg'],
      );
    });

    test('MirrorRepositoryImpl probes mirrors, records status and resets health', () async {
      final api = _MockApiClient();
      final prefs = await AppPreferences.create();
      final resolver = MirrorResolver();

      when(
        () => api.probe(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        final url = invocation.positionalArguments.first as String;
        if (url.contains('freedium-mirror.cfd')) {
          return (status: 200, latencyMs: 85, cancelled: false);
        }
        return (status: 503, latencyMs: 1200, cancelled: false);
      });

      final repo = MirrorRepositoryImpl(
        prefs: prefs,
        api: api,
        resolver: resolver,
      );

      final single = await repo.probe('freedium');
      expect(single.valueOrNull?.status, MirrorStatus.healthy);
      expect(single.valueOrNull?.latencyMs, 85);

      await repo.resetHealth('freedium');
      expect(resolver.healthFor('freedium').status, MirrorStatus.unknown);

      await repo.setPreferred('freedium-legacy');
      expect(await repo.preferredId(), 'freedium-legacy');
    });
  });

  group('CorpusCubit, AppSettingsCubit & ReaderSettingsCubit', () {
    test('CorpusCubit loads latest hits and hydrates titles', () async {
      final repo = _MockCorpusRepo();
      when(
        () => repo.latest(
          since: any(named: 'since'),
          until: any(named: 'until'),
          limit: any(named: 'limit'),
          refresh: any(named: 'refresh'),
          onProgress: any(named: 'onProgress'),
          cancel: any(named: 'cancel'),
        ),
      ).thenAnswer(
        (_) async => const Right([
          CorpusHitEntity(
            url: 'https://medium.com/@dev/flutter-guide-123456',
            slug: '@dev/flutter-guide-123456',
            title: 'Flutter Guide',
          ),
        ]),
      );

      final cubit = CorpusCubit(repo);
      await cubit.latest(days: 7, limit: 20);
      expect(
        cubit.state.maybeWhen(
          loaded: (data) => data.hits.length == 1,
          orElse: () => false,
        ),
        isTrue,
      );
      await cubit.close();
    });

    test('AppSettingsCubit updates locale, cacheBudgetMb and onboardingDone', () async {
      final repo = _MockSettingsRepo();
      when(() => repo.load())
          .thenAnswer((_) async => const Right(AppSettingsEntity()));
      when(() => repo.save(any())).thenAnswer((_) async => const Right(unit));

      final cubit = AppSettingsCubit(repository: repo);
      await cubit.load();
      await cubit.setLocale('en');
      await cubit.setCacheBudget(500);
      await cubit.completeOnboarding();

      cubit.state.maybeWhen(
        ready: (settings) {
          expect(settings.localeCode, 'en');
          expect(settings.cacheBudgetMb, 500);
          expect(settings.onboardingDone, isTrue);
        },
        orElse: () => fail('Expected ready state'),
      );
      await cubit.close();
    });

    test('ReaderSettingsCubit clamps font size, toggles progress and resets defaults', () async {
      final repo = _MockSettingsRepo();
      when(() => repo.loadReader())
          .thenAnswer((_) async => const Right(ReaderPreferencesEntity()));
      when(() => repo.saveReader(any()))
          .thenAnswer((_) async => const Right(unit));

      final cubit = ReaderSettingsCubit(repo);
      await cubit.load();
      await cubit.setFontSize(40);
      await cubit.setTheme(ReaderThemeMode.sepia);
      await cubit.setShowProgress(false);

      cubit.state.maybeWhen(
        ready: (prefs) {
          expect(prefs.fontSize, 28);
          expect(prefs.themeMode, ReaderThemeMode.sepia);
          expect(prefs.showProgress, isFalse);
        },
        orElse: () => fail('Expected ready state'),
      );

      await cubit.reset();
      cubit.state.maybeWhen(
        ready: (prefs) {
          expect(prefs.fontSize, 17.0);
          expect(prefs.themeMode, ReaderThemeMode.dark);
        },
        orElse: () => fail('Expected ready state'),
      );
      await cubit.close();
    });
  });
}
