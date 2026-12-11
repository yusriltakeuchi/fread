// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'fread';

  @override
  String get tagline => 'No walls.';

  @override
  String get navFeed => 'Feed';

  @override
  String get navSearch => 'Search';

  @override
  String get navLibrary => 'Library';

  @override
  String get navSettings => 'Settings';

  @override
  String get onboardingTitle1 => 'Read without a paywall';

  @override
  String get onboardingBody1 =>
      'Paste a Medium link and fread opens it through a public mirror. No account, no ads.';

  @override
  String get onboardingShareNoteAndroid =>
      'On Android, you can also pick \"Share to fread\" directly from your browser or any other app.';

  @override
  String get onboardingTitle2 => 'Read calmly';

  @override
  String get onboardingBody2 =>
      'Five reading themes, four typefaces and a width that stays comfortable on any screen.';

  @override
  String get onboardingTitle3 => 'Save and read offline';

  @override
  String get onboardingBody3 =>
      'Favorites, downloaded articles and reading history stay on your device.';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get start => 'Start reading';

  @override
  String get unlockTitle => 'Read a Medium article';

  @override
  String get unlockHint => 'medium.com/@author/title';

  @override
  String get paste => 'Paste';

  @override
  String get clear => 'Clear';

  @override
  String get open => 'Open';

  @override
  String get invalidUrl => 'That does not look like a Medium article link.';

  @override
  String get latest => 'Latest';

  @override
  String get trending => 'Trending';

  @override
  String get thisWeek => 'This week';

  @override
  String get thisMonth => 'This month';

  @override
  String get longReads => 'Long reads';

  @override
  String get unlocked => 'unlocked';

  @override
  String get noArticles => 'No articles for this filter';

  @override
  String get noArticlesBody => 'Try another filter or refresh the feed.';

  @override
  String get retry => 'Retry';

  @override
  String get switchMirror => 'Switch mirror';

  @override
  String get offlineMode => 'Offline mode · showing the last snapshot';

  @override
  String get staleSnapshot => 'Stale snapshot · pull to refresh';

  @override
  String get backendError =>
      'The mirror reported a problem. The last feed is still shown.';

  @override
  String get mirrorEmptyFeed => 'The mirror has no articles yet.';

  @override
  String get searchHint => 'Search articles, authors, collections';

  @override
  String get quick => 'Quick';

  @override
  String get deep => 'Deep';

  @override
  String get corpus => 'Corpus';

  @override
  String get quickHint => 'Search titles, authors, collections and summaries.';

  @override
  String get deepHint => 'Scans the top 60 articles for every keyword.';

  @override
  String get deepCostWarning =>
      'Scanning up to 60 articles. May take time and data.';

  @override
  String get corpusHint => 'Searches Medium\'s public sitemap by slug.';

  @override
  String get corpusAllConfirmTitle => 'Scan entire corpus?';

  @override
  String get corpusAllConfirmBody =>
      'The All range may scan tens of thousands of URLs across many daily sitemaps. Continue?';

  @override
  String get exploreLatest => 'Explore latest';

  @override
  String get reloadIndex => 'Reload index';

  @override
  String get fetchRealTitles => 'Fetch real titles';

  @override
  String get customRange => 'Custom range';

  @override
  String get sitemapsLabel => 'sitemaps';

  @override
  String get sitemapErrorsLabel => 'errors';

  @override
  String get cancel => 'Cancel';

  @override
  String get searchEmpty => 'No matches';

  @override
  String get searchEmptyBody => 'Loosen the keywords or try Deep search.';

  @override
  String get searchHistory => 'Recent searches';

  @override
  String get library => 'Library';

  @override
  String get favorites => 'Favorites';

  @override
  String get offline => 'Offline';

  @override
  String get history => 'History';

  @override
  String get noFavorites => 'No favorites yet';

  @override
  String get noFavoritesBody => 'Tap the heart on any article to keep it here.';

  @override
  String get noOffline => 'Nothing downloaded';

  @override
  String get noOfflineBody =>
      'Download an article from its reader to read it on a plane.';

  @override
  String get noHistory => 'No reading history';

  @override
  String get noHistoryBody =>
      'Articles you open will appear here with your progress.';

  @override
  String get clearHistory => 'Clear history';

  @override
  String get clearHistoryConfirm => 'Clear all reading history?';

  @override
  String get sortRecentlySaved => 'Recently saved';

  @override
  String get sortRecentlyPublished => 'Newest published';

  @override
  String get sortTitleAsc => 'Title A–Z';

  @override
  String get sortReadingTime => 'Reading time';

  @override
  String get deleteOfflineTooTitle => 'Delete offline copy too?';

  @override
  String get deleteOfflineTooBody =>
      'This article also has an offline copy. Delete its offline files as well?';

  @override
  String get keepOffline => 'Keep offline';

  @override
  String get favorite => 'Favorite';

  @override
  String get unfavorite => 'Remove favorite';

  @override
  String get download => 'Download offline';

  @override
  String get fullSizeImages => 'Full-size images';

  @override
  String get updateCopy => 'Update copy';

  @override
  String get removeOffline => 'Remove offline copy';

  @override
  String get share => 'Share';

  @override
  String get shareOriginal => 'Share original Medium link';

  @override
  String get shareMirror => 'Share mirror link';

  @override
  String get openOriginal => 'Open original';

  @override
  String get openInMirror => 'Open in mirror';

  @override
  String get openInBrowser => 'Open in browser';

  @override
  String get copyLink => 'Copy link';

  @override
  String get copyMirrorLink => 'Copy mirror link';

  @override
  String get linkCopied => 'Link copied';

  @override
  String get shareImageLink => 'Share image link';

  @override
  String get unrecognizedLink =>
      'Unrecognized link — enter a Medium article URL.';

  @override
  String get appearance => 'Appearance';

  @override
  String get readingTheme => 'Reading theme';

  @override
  String get font => 'Font';

  @override
  String get size => 'Size';

  @override
  String get lineHeight => 'Line height';

  @override
  String get alignment => 'Alignment';

  @override
  String get left => 'Left';

  @override
  String get justify => 'Justify';

  @override
  String get showProgress => 'Reading progress';

  @override
  String get resetDefaults => 'Reset to defaults';

  @override
  String get previewParagraph1 =>
      'Good reading software is quiet. A paragraph should have enough room on both sides that your eyes do not tire before the thought finishes.';

  @override
  String get previewParagraph2 =>
      'Deliberate typography lets the author\'s prose lead — no banners, no ads, and no noisy chrome competing for attention.';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSepia => 'Sepia';

  @override
  String get themeOled => 'OLED';

  @override
  String get fontSans => 'Sans';

  @override
  String get fontGrotesk => 'Grotesk';

  @override
  String get fontMono => 'Mono';

  @override
  String get fontSerif => 'Serif';

  @override
  String get settingsReading => 'Reading';

  @override
  String get settingsSource => 'Source';

  @override
  String get settingsStorage => 'Storage';

  @override
  String get settingsGeneral => 'General';

  @override
  String get settingsAbout => 'About';

  @override
  String get primaryMirror => 'Primary mirror';

  @override
  String get auto => 'Auto';

  @override
  String get automaticFallback => 'Automatic fallback';

  @override
  String get mirrorDisclaimer =>
      'Third-party mirrors can change or go down at any time. Keep automatic fallback on to switch seamlessly.';

  @override
  String get mirrorDownWarning =>
      'This mirror is currently marked unavailable, but it will still be tried first.';

  @override
  String get testAll => 'Test all';

  @override
  String get testMirror => 'Test mirror';

  @override
  String get resetHealth => 'Reset health';

  @override
  String get webBadge => 'WEB';

  @override
  String get cache => 'Cache';

  @override
  String get cacheBudget => 'Budget';

  @override
  String get storageSummary => 'Storage summary';

  @override
  String get storageArticles => 'Offline articles';

  @override
  String get storageImages => 'Offline images';

  @override
  String get storageCorpus => 'Corpus cache';

  @override
  String get storageFeed => 'Feed snapshot';

  @override
  String get storageFavoritesSafeNote =>
      'Favorites are never automatically deleted from this screen.';

  @override
  String get clearCorpus => 'Clear corpus cache';

  @override
  String get deleteNonFavorite => 'Delete non-favorite articles';

  @override
  String get deleteAllOffline => 'Delete all offline copies';

  @override
  String get clearFeed => 'Clear feed snapshot';

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'Follow system';

  @override
  String get autoOpenShared => 'Open shared links automatically';

  @override
  String get about => 'About';

  @override
  String get version => 'Version';

  @override
  String get credits => 'Credits';

  @override
  String get creditsSummary =>
      'Freedium · Medium Sitemap · Flutter & open-source libraries · Space Grotesk, Ubuntu, Space Mono, Literata';

  @override
  String get support => 'Support';

  @override
  String get supportDialogBody =>
      'Enjoying fread? Share feedback, report an issue, or reach out by email.';

  @override
  String get rateApp => 'Rate fread';

  @override
  String get licenses => 'Licenses';

  @override
  String get diagnostics => 'Copy diagnostics';

  @override
  String get diagnosticsCopied => 'Diagnostics copied';

  @override
  String get reportBug => 'Report a bug';

  @override
  String get contentDisclaimer =>
      'fread renders articles fetched from public mirrors. Content belongs to its authors. Link back to the original.';

  @override
  String get webFallback => 'Fallback mode';

  @override
  String get webFallbackBody => 'Fallback mode. Rendering follows the mirror.';

  @override
  String get externalHostPrompt =>
      'This link navigates outside the mirror host. Open in your external browser?';

  @override
  String get readOfflineCopy => 'Read offline copy';

  @override
  String get tryAnotherMirror => 'Try another mirror';

  @override
  String get openInWebView => 'Open in WebView';

  @override
  String get offlineCopy => 'Offline copy';

  @override
  String get offlineActionUnavailable => 'Unavailable in offline mode';

  @override
  String get downloading => 'Downloading…';

  @override
  String get downloadComplete => 'Saved for offline reading';

  @override
  String get downloadFailed => 'Download failed';

  @override
  String get deleted => 'Deleted';

  @override
  String get undo => 'Undo';

  @override
  String get saved => 'Saved';

  @override
  String get removed => 'Removed';

  @override
  String get errorNetwork => 'Cannot reach the mirror.';

  @override
  String get errorTimeout => 'The connection took too long. Try again.';

  @override
  String get errorRateLimit =>
      'The mirror is limiting requests. Wait a moment.';

  @override
  String get errorMirror => 'The mirror is having problems.';

  @override
  String get errorNotFound => 'Article not found on this mirror.';

  @override
  String get errorParse => 'The page could not be read.';

  @override
  String get errorStorage => 'Storage is full.';

  @override
  String get errorOfflineMissing => 'Offline copy not found.';

  @override
  String get errorUnknown => 'Something went wrong.';

  @override
  String rateLimitWait(int seconds) {
    return 'Retry in ${seconds}s';
  }

  @override
  String resumeFrom(int percent) {
    return 'Resume from $percent%';
  }

  @override
  String get resumeAction => 'Resume';

  @override
  String get unknownAuthor => 'Unknown author';

  @override
  String get searchProgress => 'Searching';

  @override
  String get urlsScanned => 'URLs';

  @override
  String get hits => 'hits';

  @override
  String get days => 'days';

  @override
  String get day7 => '7 days';

  @override
  String get day30 => '30 days';

  @override
  String get day90 => '90 days';

  @override
  String get all => 'All';

  @override
  String get loadMore => 'Load more';

  @override
  String get seeAll => 'See all';

  @override
  String get emptyFeed => 'Nothing here yet';

  @override
  String get minRead => 'min read';

  @override
  String get free => 'Free';

  @override
  String get corpusBadge => 'Corpus';

  @override
  String get verified => 'Verified';

  @override
  String get unverified => 'Unverified';

  @override
  String get matchTitle => 'TITLE';

  @override
  String get matchAuthor => 'AUTHOR';

  @override
  String get matchCollection => 'COLLECTION';

  @override
  String get matchSummary => 'SUMMARY';

  @override
  String get matchSlug => 'SLUG';

  @override
  String get matchBody => 'BODY';

  @override
  String get lastError => 'Last error';

  @override
  String get latency => 'Latency';

  @override
  String get statusHealthy => 'Ready';

  @override
  String get statusDegraded => 'Unstable';

  @override
  String get statusDown => 'Unavailable';

  @override
  String get statusUnknown => 'Not tested';

  @override
  String get articleActions => 'Article actions';

  @override
  String get export => 'Export';

  @override
  String get exportMarkdown => 'Export Markdown';

  @override
  String get copyMarkdown => 'Copy Markdown';

  @override
  String get copyMarkdownNoImages => 'Copy Markdown (no images)';

  @override
  String get copyPlainText => 'Copy plain text';

  @override
  String get copyHtml => 'Copy HTML';

  @override
  String get shareMarkdownFile => 'Share .md file';

  @override
  String get shareHtmlFile => 'Share .html file';

  @override
  String get includeMetadata => 'Include YAML metadata';

  @override
  String get copied => 'Copied to clipboard';

  @override
  String get tableOfContents => 'Contents';

  @override
  String get source => 'Source';

  @override
  String get more => 'More';

  @override
  String get search => 'Search';

  @override
  String get partialResults =>
      'Partial results — scan was cancelled or some sources timed out.';

  @override
  String get fontSizeLabel => 'Font size';

  @override
  String get back => 'Back';

  @override
  String get close => 'Close';

  @override
  String get linkShared => 'Link shared';

  @override
  String get delete => 'Delete';

  @override
  String get smaller => 'Smaller';

  @override
  String get larger => 'Larger';

  @override
  String get confirm => 'Confirm';

  @override
  String get noImages => 'No images in this article';

  @override
  String get pasteClipboardLink => 'Paste from clipboard';

  @override
  String get moreOptions => 'All reader settings';

  @override
  String get mirrorBehavior => 'Behavior';

  @override
  String get copyCode => 'Copy';

  @override
  String get copiedShort => 'Copied';

  @override
  String get forward => 'Forward';

  @override
  String get inAppBrowser => 'Browser';

  @override
  String get pageLoadError => 'Could not load this page.';

  @override
  String get author => 'Author';

  @override
  String get github => 'GitHub';

  @override
  String get followDeviceLanguage => 'Follow device language';
}
