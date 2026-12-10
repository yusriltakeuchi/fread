/// Feed filters, mirroring the Python `FILTERS` / `FILTER_ALIASES` table.
enum FeedFilter {
  latest('latest'),
  trending('trending'),
  week('week'),
  long('long');

  const FeedFilter(this.wire);
  final String wire;

  static FeedFilter fromWire(String? raw) {
    final value = (raw ?? '').trim().toLowerCase();
    return switch (value) {
      'new' || 'recent' || 'home' || 'latest' => FeedFilter.latest,
      'trend' || 'random' || 'trending' => FeedFilter.trending,
      'this-week' || 'thisweek' || '7d' || 'week' => FeedFilter.week,
      'long-reads' || 'longreads' || 'long_reads' || 'long' => FeedFilter.long,
      _ => FeedFilter.latest,
    };
  }
}

enum ArticleSource { feed, trending, rss, corpus, search, unknown }

enum SearchMode { quick, deep, corpus }

enum SearchMatchKind {
  title,
  creator,
  collection,
  excerpt,
  slug,
  body,
  verified,
}

enum SearchStatus { idle, running, cancelled, completed, failed }

enum ReaderThemeMode {
  system,
  light,
  dark,
  sepia,
  oled;

  static ReaderThemeMode fromName(String? name) =>
      ReaderThemeMode.values.firstWhere(
        (mode) => mode.name == name,
        orElse: () => ReaderThemeMode.system,
      );
}

enum ReaderFontFamily {
  sans('Ubuntu'),
  grotesk('SpaceGrotesk'),
  mono('SpaceMono'),
  serif('Literata');

  const ReaderFontFamily(this.assetFamily);
  final String assetFamily;

  static ReaderFontFamily fromName(String? name) =>
      ReaderFontFamily.values.firstWhere(
        (font) => font.name == name,
        orElse: () => ReaderFontFamily.sans,
      );
}

enum ReaderTextAlign { start, justify }

enum MirrorStatus { healthy, degraded, down, unknown }

enum MirrorKind { native, web }

enum LibraryTab { favorites, offline, history }

enum SortOrder { recentlySaved, recentlyPublished, titleAsc, readingTimeDesc }

enum HistoryFilter { all, week, month }
