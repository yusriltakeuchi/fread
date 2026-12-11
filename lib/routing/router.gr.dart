// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'router.dart';

/// generated route for
/// [AboutScreen]
class AboutRoute extends PageRouteInfo<void> {
  const AboutRoute({List<PageRouteInfo>? children})
    : super(AboutRoute.name, initialChildren: children);

  static const String name = 'AboutRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AboutScreen();
    },
  );
}

/// generated route for
/// [ArticleScreen]
class ArticleRoute extends PageRouteInfo<ArticleRouteArgs> {
  ArticleRoute({
    Key? key,
    required ArticlePageArgs args,
    List<PageRouteInfo>? children,
  }) : super(
         ArticleRoute.name,
         args: ArticleRouteArgs(key: key, args: args),
         initialChildren: children,
       );

  static const String name = 'ArticleRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ArticleRouteArgs>();
      return ArticleScreen(key: args.key, args: args.args);
    },
  );
}

class ArticleRouteArgs {
  const ArticleRouteArgs({this.key, required this.args});

  final Key? key;

  final ArticlePageArgs args;

  @override
  String toString() {
    return 'ArticleRouteArgs{key: $key, args: $args}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ArticleRouteArgs) return false;
    return key == other.key && args == other.args;
  }

  @override
  int get hashCode => key.hashCode ^ args.hashCode;
}

/// generated route for
/// [CorpusLatestScreen]
class CorpusLatestRoute extends PageRouteInfo<CorpusLatestRouteArgs> {
  CorpusLatestRoute({
    Key? key,
    required CorpusLatestPageArgs args,
    List<PageRouteInfo>? children,
  }) : super(
         CorpusLatestRoute.name,
         args: CorpusLatestRouteArgs(key: key, args: args),
         initialChildren: children,
       );

  static const String name = 'CorpusLatestRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CorpusLatestRouteArgs>();
      return CorpusLatestScreen(key: args.key, args: args.args);
    },
  );
}

class CorpusLatestRouteArgs {
  const CorpusLatestRouteArgs({this.key, required this.args});

  final Key? key;

  final CorpusLatestPageArgs args;

  @override
  String toString() {
    return 'CorpusLatestRouteArgs{key: $key, args: $args}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CorpusLatestRouteArgs) return false;
    return key == other.key && args == other.args;
  }

  @override
  int get hashCode => key.hashCode ^ args.hashCode;
}

/// generated route for
/// [FeedScreen]
class FeedRoute extends PageRouteInfo<void> {
  const FeedRoute({List<PageRouteInfo>? children})
    : super(FeedRoute.name, initialChildren: children);

  static const String name = 'FeedRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const FeedScreen();
    },
  );
}

/// generated route for
/// [ImageGalleryScreen]
class ImageGalleryRoute extends PageRouteInfo<ImageGalleryRouteArgs> {
  ImageGalleryRoute({
    Key? key,
    required ImageGalleryPageArgs args,
    List<PageRouteInfo>? children,
  }) : super(
         ImageGalleryRoute.name,
         args: ImageGalleryRouteArgs(key: key, args: args),
         initialChildren: children,
       );

  static const String name = 'ImageGalleryRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ImageGalleryRouteArgs>();
      return ImageGalleryScreen(key: args.key, args: args.args);
    },
  );
}

class ImageGalleryRouteArgs {
  const ImageGalleryRouteArgs({this.key, required this.args});

  final Key? key;

  final ImageGalleryPageArgs args;

  @override
  String toString() {
    return 'ImageGalleryRouteArgs{key: $key, args: $args}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ImageGalleryRouteArgs) return false;
    return key == other.key && args == other.args;
  }

  @override
  int get hashCode => key.hashCode ^ args.hashCode;
}

/// generated route for
/// [InAppBrowserScreen]
class InAppBrowserRoute extends PageRouteInfo<InAppBrowserRouteArgs> {
  InAppBrowserRoute({
    Key? key,
    required InAppBrowserPageArgs args,
    List<PageRouteInfo>? children,
  }) : super(
         InAppBrowserRoute.name,
         args: InAppBrowserRouteArgs(key: key, args: args),
         initialChildren: children,
       );

  static const String name = 'InAppBrowserRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<InAppBrowserRouteArgs>();
      return InAppBrowserScreen(key: args.key, args: args.args);
    },
  );
}

class InAppBrowserRouteArgs {
  const InAppBrowserRouteArgs({this.key, required this.args});

  final Key? key;

  final InAppBrowserPageArgs args;

  @override
  String toString() {
    return 'InAppBrowserRouteArgs{key: $key, args: $args}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InAppBrowserRouteArgs) return false;
    return key == other.key && args == other.args;
  }

  @override
  int get hashCode => key.hashCode ^ args.hashCode;
}

/// generated route for
/// [LibraryScreen]
class LibraryRoute extends PageRouteInfo<void> {
  const LibraryRoute({List<PageRouteInfo>? children})
    : super(LibraryRoute.name, initialChildren: children);

  static const String name = 'LibraryRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LibraryScreen();
    },
  );
}

/// generated route for
/// [MainScreen]
class MainRoute extends PageRouteInfo<void> {
  const MainRoute({List<PageRouteInfo>? children})
    : super(MainRoute.name, initialChildren: children);

  static const String name = 'MainRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MainScreen();
    },
  );
}

/// generated route for
/// [MirrorSettingsScreen]
class MirrorSettingsRoute extends PageRouteInfo<void> {
  const MirrorSettingsRoute({List<PageRouteInfo>? children})
    : super(MirrorSettingsRoute.name, initialChildren: children);

  static const String name = 'MirrorSettingsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MirrorSettingsScreen();
    },
  );
}

/// generated route for
/// [OnboardingScreen]
class OnboardingRoute extends PageRouteInfo<void> {
  const OnboardingRoute({List<PageRouteInfo>? children})
    : super(OnboardingRoute.name, initialChildren: children);

  static const String name = 'OnboardingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OnboardingScreen();
    },
  );
}

/// generated route for
/// [ReaderAppearanceScreen]
class ReaderAppearanceRoute extends PageRouteInfo<void> {
  const ReaderAppearanceRoute({List<PageRouteInfo>? children})
    : super(ReaderAppearanceRoute.name, initialChildren: children);

  static const String name = 'ReaderAppearanceRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ReaderAppearanceScreen();
    },
  );
}

/// generated route for
/// [SearchScreen]
class SearchRoute extends PageRouteInfo<void> {
  const SearchRoute({List<PageRouteInfo>? children})
    : super(SearchRoute.name, initialChildren: children);

  static const String name = 'SearchRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SearchScreen();
    },
  );
}

/// generated route for
/// [SettingsScreen]
class SettingsRoute extends PageRouteInfo<void> {
  const SettingsRoute({List<PageRouteInfo>? children})
    : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SettingsScreen();
    },
  );
}

/// generated route for
/// [SplashScreen]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashScreen();
    },
  );
}

/// generated route for
/// [StorageSettingsScreen]
class StorageSettingsRoute extends PageRouteInfo<void> {
  const StorageSettingsRoute({List<PageRouteInfo>? children})
    : super(StorageSettingsRoute.name, initialChildren: children);

  static const String name = 'StorageSettingsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const StorageSettingsScreen();
    },
  );
}

/// generated route for
/// [WebFallbackScreen]
class WebFallbackRoute extends PageRouteInfo<WebFallbackRouteArgs> {
  WebFallbackRoute({
    Key? key,
    required WebFallbackPageArgs args,
    List<PageRouteInfo>? children,
  }) : super(
         WebFallbackRoute.name,
         args: WebFallbackRouteArgs(key: key, args: args),
         initialChildren: children,
       );

  static const String name = 'WebFallbackRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WebFallbackRouteArgs>();
      return WebFallbackScreen(key: args.key, args: args.args);
    },
  );
}

class WebFallbackRouteArgs {
  const WebFallbackRouteArgs({this.key, required this.args});

  final Key? key;

  final WebFallbackPageArgs args;

  @override
  String toString() {
    return 'WebFallbackRouteArgs{key: $key, args: $args}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WebFallbackRouteArgs) return false;
    return key == other.key && args == other.args;
  }

  @override
  int get hashCode => key.hashCode ^ args.hashCode;
}
