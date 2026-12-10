import 'package:get_it/get_it.dart';
import 'package:fread/application/cubits/app_settings_cubit.dart';
import 'package:fread/application/cubits/article_cubit.dart';
import 'package:fread/application/cubits/corpus_cubit.dart';
import 'package:fread/application/cubits/feed_cubit.dart';
import 'package:fread/application/cubits/library_cubit.dart';
import 'package:fread/application/cubits/mirror_cubit.dart';
import 'package:fread/application/cubits/reader_settings_cubit.dart';
import 'package:fread/application/cubits/search_cubit.dart';
import 'package:fread/application/cubits/share_intake_cubit.dart';
import 'package:fread/application/cubits/unlock_cubit.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/networks/api_client.dart';
import 'package:fread/core/storage/app_preferences.dart';
import 'package:fread/core/storage/article_file_store.dart';
import 'package:fread/core/storage/corpus_cache_store.dart';
import 'package:fread/core/storage/library_store.dart';
import 'package:fread/domain/repositories/article_repository.dart';
import 'package:fread/domain/repositories/corpus_repository.dart';
import 'package:fread/domain/repositories/feed_repository.dart';
import 'package:fread/domain/repositories/library_repository.dart';
import 'package:fread/domain/repositories/mirror_repository.dart';
import 'package:fread/domain/repositories/search_repository.dart';
import 'package:fread/domain/repositories/settings_repository.dart';
import 'package:fread/domain/services/mirror_resolver.dart';
import 'package:fread/infrastructure/datasources/article_remote_data_source.dart';
import 'package:fread/infrastructure/datasources/feed_remote_data_source.dart';
import 'package:fread/infrastructure/datasources/sitemap_remote_data_source.dart';
import 'package:fread/infrastructure/repositories/article_repository_impl.dart';
import 'package:fread/infrastructure/repositories/corpus_repository_impl.dart';
import 'package:fread/infrastructure/repositories/feed_repository_impl.dart';
import 'package:fread/infrastructure/repositories/library_repository_impl.dart';
import 'package:fread/infrastructure/repositories/mirror_repository_impl.dart';
import 'package:fread/infrastructure/repositories/search_repository_impl.dart';
import 'package:fread/infrastructure/repositories/settings_repository_impl.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  if (getIt.isRegistered<AppPreferences>()) return;

  final prefs = await AppPreferences.create();
  final settings = prefs.readSettings();
  getIt.registerSingleton<AppPreferences>(prefs);

  getIt.registerLazySingleton<ApiClient>(
    () => ApiClient(baseUrl: Endpoint.mirrorBase),
  );
  getIt.registerLazySingleton<MirrorResolver>(
    () => MirrorResolver(
      health: prefs.readMirrorHealth(),
      preferredId: settings.preferredMirrorId,
      autoFallback: settings.autoFallback,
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
    () => LibraryStore(prefs: getIt(), files: getIt()),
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
  getIt.registerLazySingleton<FeedRepository>(
    () => FeedRepositoryImpl(remote: getIt(), files: getIt()),
  );
  getIt.registerLazySingleton<ArticleRepository>(
    () => ArticleRepositoryImpl(
      remote: getIt(),
      files: getIt(),
      resolver: getIt(),
    ),
  );
  getIt.registerLazySingleton<LibraryRepository>(
    () => LibraryRepositoryImpl(getIt<LibraryStore>()),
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

  // Cubits
  getIt.registerLazySingleton<AppSettingsCubit>(
    () => AppSettingsCubit(repository: getIt(), resolver: getIt()),
  );
  getIt.registerLazySingleton<ReaderSettingsCubit>(
    () => ReaderSettingsCubit(getIt()),
  );
  getIt.registerLazySingleton<MirrorCubit>(
    () => MirrorCubit(mirrors: getIt(), settings: getIt()),
  );
  getIt.registerLazySingleton<ShareIntakeCubit>(ShareIntakeCubit.new);
  getIt.registerLazySingleton<LibraryCubit>(() => LibraryCubit(getIt()));

  getIt.registerFactory<FeedCubit>(() => FeedCubit(getIt()));
  getIt.registerFactory<UnlockCubit>(UnlockCubit.new);
  getIt.registerFactory<ArticleCubit>(
    () => ArticleCubit(articles: getIt(), library: getIt()),
  );
  getIt.registerFactory<SearchCubit>(
    () => SearchCubit(search: getIt(), corpus: getIt(), prefs: getIt()),
  );
  getIt.registerFactory<CorpusCubit>(() => CorpusCubit(getIt()));
}
