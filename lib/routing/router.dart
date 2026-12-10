import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:fread/routing/route_args.dart';
import 'package:fread/presentation/screens/about_screen.dart';
import 'package:fread/presentation/screens/article_screen.dart';
import 'package:fread/presentation/screens/corpus_latest_screen.dart';
import 'package:fread/presentation/screens/feed_screen.dart';
import 'package:fread/presentation/screens/image_gallery_screen.dart';
import 'package:fread/presentation/screens/library_screen.dart';
import 'package:fread/presentation/screens/main_screen.dart';
import 'package:fread/presentation/screens/mirror_settings_screen.dart';
import 'package:fread/presentation/screens/onboarding_screen.dart';
import 'package:fread/presentation/screens/reader_appearance_screen.dart';
import 'package:fread/presentation/screens/search_screen.dart';
import 'package:fread/presentation/screens/settings_screen.dart';
import 'package:fread/presentation/screens/splash_screen.dart';
import 'package:fread/presentation/screens/storage_settings_screen.dart';
import 'package:fread/presentation/screens/web_fallback_screen.dart';

part 'router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, initial: true, path: '/'),
    AutoRoute(page: OnboardingRoute.page, path: '/onboarding'),
    AutoRoute(
      page: MainRoute.page,
      path: '/main',
      children: [
        AutoRoute(page: FeedRoute.page, path: 'feed'),
        AutoRoute(page: SearchRoute.page, path: 'search'),
        AutoRoute(page: LibraryRoute.page, path: 'library'),
        AutoRoute(page: SettingsRoute.page, path: 'settings'),
      ],
    ),
    AutoRoute(page: ArticleRoute.page, path: '/article'),
    AutoRoute(page: ImageGalleryRoute.page, path: '/article/gallery'),
    AutoRoute(page: WebFallbackRoute.page, path: '/article/web'),
    AutoRoute(page: CorpusLatestRoute.page, path: '/search/corpus'),
    AutoRoute(page: ReaderAppearanceRoute.page, path: '/settings/reader'),
    AutoRoute(page: MirrorSettingsRoute.page, path: '/settings/mirrors'),
    AutoRoute(page: StorageSettingsRoute.page, path: '/settings/storage'),
    AutoRoute(page: AboutRoute.page, path: '/settings/about'),
  ];
}
