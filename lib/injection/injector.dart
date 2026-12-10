import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:fread/application/cubits/article/article_cubit.dart';
import 'package:fread/application/cubits/corpus/corpus_cubit.dart';
import 'package:fread/application/cubits/feed/feed_cubit.dart';
import 'package:fread/application/cubits/library/library_cubit.dart';
import 'package:fread/application/cubits/mirror/mirror_cubit.dart';
import 'package:fread/application/cubits/search/search_cubit.dart';
import 'package:fread/application/cubits/settings/app_settings_cubit.dart';
import 'package:fread/application/cubits/settings/reader_settings_cubit.dart';
import 'package:fread/application/cubits/share/share_intake_cubit.dart';
import 'package:fread/application/cubits/unlock/unlock_cubit.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/networks/api_client.dart';
import 'package:fread/core/storage/app_preferences.dart';
import 'package:fread/core/storage/article_file_store.dart';
import 'package:fread/core/storage/corpus_cache_store.dart';
import 'package:fread/core/storage/library_store.dart';
import 'package:fread/domain/repositories/article/article_repository.dart';
import 'package:fread/domain/repositories/corpus/corpus_repository.dart';
import 'package:fread/domain/repositories/feed/feed_repository.dart';
import 'package:fread/domain/repositories/library/library_repository.dart';
import 'package:fread/domain/repositories/mirror/mirror_repository.dart';
import 'package:fread/domain/repositories/search/search_repository.dart';
import 'package:fread/domain/repositories/settings/settings_repository.dart';
import 'package:fread/domain/services/mirror_resolver.dart';
import 'package:fread/infrastructure/datasources/article/article_remote_data_source.dart';
import 'package:fread/infrastructure/datasources/corpus/sitemap_remote_data_source.dart';
import 'package:fread/infrastructure/datasources/feed/feed_remote_data_source.dart';
import 'package:fread/infrastructure/repositories/article/article_repository_impl.dart';
import 'package:fread/infrastructure/repositories/corpus/corpus_repository_impl.dart';
import 'package:fread/infrastructure/repositories/feed/feed_repository_impl.dart';
import 'package:fread/infrastructure/repositories/library/library_repository_impl.dart';
import 'package:fread/infrastructure/repositories/mirror/mirror_repository_impl.dart';
import 'package:fread/infrastructure/repositories/search/search_repository_impl.dart';
import 'package:fread/infrastructure/repositories/settings/settings_repository_impl.dart';
import 'package:fread/routing/router.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  if (getIt.isRegistered<AppPreferences>()) return;

  final prefs = await AppPreferences.create();
  final settings = prefs.readSettings();
  getIt.registerSingleton<AppPreferences>(prefs);
  if (!getIt.isRegistered<AppRouter>()) {
    getIt.registerSingleton<AppRouter>(AppRouter());
  }

  getIt.registerLazySingleton<ApiClient>(
    () => ApiClient(baseUrl: Endpoint.mirrorBase),
  );
  getIt.registerLazySingleton<MirrorResolver>(
    () => MirrorResolver(
      sources: Endpoint.mirrorCatalog,
      health: prefs.readMirrorHealth(),
      preferredId: settings.preferredMirrorId,
      autoFallback: settings.autoFallback,
      onHealthChanged: (health) => unawaited(prefs.writeMirrorHealth(health)),
    ),
  );

  // Storage
  getIt.registerLazySingleton<ArticleFileStore>(
    () => ArticleFileStore(apiClient: getIt()),
  );
  getIt.registerLazySingleton<CorpusCacheStore>(
    () => CorpusCacheStore(apiClient: getIt()),
  );
  getIt.registerLazySingleton<LibraryStore>(
    () => LibraryStore(prefs: getIt(), files: getIt(), corpus: getIt()),
  );

  // Data sources
  getIt.registerLazySingleton<FeedRemoteDataSource>(
    () => FeedRemoteDataSource(api: getIt()),
  );
  getIt.registerLazySingleton<ArticleRemoteDataSource>(
    () => ArticleRemoteDataSource(api: getIt()),
  );
  getIt.registerLazySingleton<SitemapRemoteDataSource>(
    () => SitemapRemoteDataSource(api: getIt()),
  );

  // Repositories
  getIt.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(getIt<AppPreferences>()),
  );
  getIt.registerLazySingleton<FeedRepositoryImpl>(
    () => FeedRepositoryImpl(remote: getIt(), files: getIt()),
  );
  getIt.registerLazySingleton<FeedRepository>(
    () => getIt<FeedRepositoryImpl>(),
  );
  getIt.registerLazySingleton<ArticleRepository>(
    () => ArticleRepositoryImpl(
      remote: getIt(),
      files: getIt(),
      resolver: getIt(),
    ),
  );
  getIt.registerLazySingleton<LibraryRepository>(
    () => LibraryRepositoryImpl(
      getIt<LibraryStore>(),
      onFeedCleared: () => getIt<FeedRepositoryImpl>().clearMemory(),
    ),
  );
  getIt.registerLazySingleton<MirrorRepository>(
    () => MirrorRepositoryImpl(prefs: getIt(), api: getIt(), resolver: getIt()),
  );
  getIt.registerLazySingleton<SearchRepository>(
    () => SearchRepositoryImpl(feed: getIt(), articles: getIt(), api: getIt()),
  );
  getIt.registerLazySingleton<CorpusRepository>(
    () => CorpusRepositoryImpl(cache: getIt(), articles: getIt()),
  );

  // App-scope cubits
  getIt.registerLazySingleton<AppSettingsCubit>(
    () => AppSettingsCubit(
      repository: getIt(),
      resolver: getIt(),
      library: getIt(),
    ),
  );
  getIt.registerLazySingleton<ReaderSettingsCubit>(
    () => ReaderSettingsCubit(getIt()),
  );
  getIt.registerLazySingleton<LibraryCubit>(() => LibraryCubit(getIt()));
  getIt.registerLazySingleton<MirrorCubit>(
    () => MirrorCubit(
      mirrors: getIt(),
      settings: getIt(),
      resolver: getIt(),
      onSettingsUpdated: (s) => getIt<AppSettingsCubit>().syncExternal(s),
    ),
  );
  getIt.registerLazySingleton<ShareIntakeCubit>(
    () => ShareIntakeCubit(prefs: getIt()),
  );

  // Screen-scope cubits
  getIt.registerFactory<FeedCubit>(() => FeedCubit(getIt()));
  getIt.registerFactory<UnlockCubit>(() => UnlockCubit(resolver: getIt()));
  getIt.registerFactory<ArticleCubit>(
    () => ArticleCubit(
      articles: getIt(),
      library: getIt(),
      resolver: getIt(),
      settings: getIt(),
      onDownloadStateChanged: (active) =>
          getIt<LibraryCubit>().setDownloadActive(active),
    ),
  );
  getIt.registerFactory<SearchCubit>(
    () => SearchCubit(search: getIt(), corpus: getIt(), prefs: getIt()),
  );
  getIt.registerFactory<CorpusCubit>(() => CorpusCubit(getIt()));
}
