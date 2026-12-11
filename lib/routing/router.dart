import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:fread/routing/route_args.dart';
import 'package:fread/presentation/screens/settings/about_screen.dart';
import 'package:fread/presentation/screens/article/article_screen.dart';
import 'package:fread/presentation/screens/search/corpus_latest_screen.dart';
import 'package:fread/presentation/screens/feed/feed_screen.dart';
import 'package:fread/presentation/screens/article/image_gallery_screen.dart';
import 'package:fread/presentation/screens/article/in_app_browser_screen.dart';
import 'package:fread/presentation/screens/library/library_screen.dart';
import 'package:fread/presentation/screens/main/main_screen.dart';
import 'package:fread/presentation/screens/settings/mirror_settings_screen.dart';
import 'package:fread/presentation/screens/onboarding/onboarding_screen.dart';
import 'package:fread/presentation/screens/settings/reader_appearance_screen.dart';
import 'package:fread/presentation/screens/search/search_screen.dart';
import 'package:fread/presentation/screens/settings/settings_screen.dart';
import 'package:fread/presentation/screens/splash/splash_screen.dart';
import 'package:fread/presentation/screens/settings/storage_settings_screen.dart';
import 'package:fread/presentation/screens/article/web_fallback_screen.dart';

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
    AutoRoute(page: InAppBrowserRoute.page, path: '/browser'),
    AutoRoute(page: WebFallbackRoute.page, path: '/article/web'),
    AutoRoute(page: CorpusLatestRoute.page, path: '/search/corpus'),
    AutoRoute(page: ReaderAppearanceRoute.page, path: '/settings/reader'),
    AutoRoute(page: MirrorSettingsRoute.page, path: '/settings/mirrors'),
    AutoRoute(page: StorageSettingsRoute.page, path: '/settings/storage'),
    AutoRoute(page: AboutRoute.page, path: '/settings/about'),
  ];
}
