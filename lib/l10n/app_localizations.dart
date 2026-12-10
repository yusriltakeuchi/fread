import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'fread'**
  String get appName;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'No walls.'**
  String get tagline;

  /// No description provided for @navFeed.
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get navFeed;

  /// No description provided for @navSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get navSearch;

  /// No description provided for @navLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get navLibrary;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Read without a paywall'**
  String get onboardingTitle1;

  /// No description provided for @onboardingBody1.
  ///
  /// In en, this message translates to:
  /// **'Paste a Medium link and fread opens it through a public mirror. No account, no ads.'**
  String get onboardingBody1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Read calmly'**
  String get onboardingTitle2;

  /// No description provided for @onboardingBody2.
  ///
  /// In en, this message translates to:
  /// **'Five reading themes, four typefaces and a width that stays comfortable on any screen.'**
  String get onboardingBody2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Save and read offline'**
  String get onboardingTitle3;

  /// No description provided for @onboardingBody3.
  ///
  /// In en, this message translates to:
  /// **'Favorites, downloaded articles and reading history stay on your device.'**
  String get onboardingBody3;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start reading'**
  String get start;

  /// No description provided for @unlockTitle.
  ///
  /// In en, this message translates to:
  /// **'Read a Medium article'**
  String get unlockTitle;

  /// No description provided for @unlockHint.
  ///
  /// In en, this message translates to:
  /// **'medium.com/@author/title'**
  String get unlockHint;

  /// No description provided for @paste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get paste;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @invalidUrl.
  ///
  /// In en, this message translates to:
  /// **'That does not look like a Medium article link.'**
  String get invalidUrl;

  /// No description provided for @latest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get latest;

  /// No description provided for @trending.
  ///
  /// In en, this message translates to:
  /// **'Trending'**
  String get trending;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get thisWeek;

  /// No description provided for @longReads.
  ///
  /// In en, this message translates to:
  /// **'Long reads'**
  String get longReads;

  /// No description provided for @unlocked.
  ///
  /// In en, this message translates to:
  /// **'unlocked'**
  String get unlocked;

  /// No description provided for @noArticles.
  ///
  /// In en, this message translates to:
  /// **'No articles for this filter'**
  String get noArticles;

  /// No description provided for @noArticlesBody.
  ///
  /// In en, this message translates to:
  /// **'Try another filter or refresh the feed.'**
  String get noArticlesBody;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @switchMirror.
  ///
  /// In en, this message translates to:
  /// **'Switch mirror'**
  String get switchMirror;

  /// No description provided for @offlineMode.
  ///
  /// In en, this message translates to:
  /// **'Offline mode · showing the last snapshot'**
  String get offlineMode;

  /// No description provided for @backendError.
  ///
  /// In en, this message translates to:
  /// **'The mirror reported a problem. The last feed is still shown.'**
  String get backendError;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search articles, authors, collections'**
  String get searchHint;

  /// No description provided for @quick.
  ///
  /// In en, this message translates to:
  /// **'Quick'**
  String get quick;

  /// No description provided for @deep.
  ///
  /// In en, this message translates to:
  /// **'Deep'**
  String get deep;

  /// No description provided for @corpus.
  ///
  /// In en, this message translates to:
  /// **'Corpus'**
  String get corpus;

  /// No description provided for @quickHint.
  ///
  /// In en, this message translates to:
  /// **'Search titles, authors, collections and summaries.'**
  String get quickHint;

  /// No description provided for @deepHint.
  ///
  /// In en, this message translates to:
  /// **'Scans the top 60 articles for every keyword.'**
  String get deepHint;

  /// No description provided for @corpusHint.
  ///
  /// In en, this message translates to:
  /// **'Searches Medium\'s public sitemap by slug.'**
  String get corpusHint;

  /// No description provided for @exploreLatest.
  ///
  /// In en, this message translates to:
  /// **'Explore latest'**
  String get exploreLatest;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @searchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get searchEmpty;

  /// No description provided for @searchEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Loosen the keywords or try Deep search.'**
  String get searchEmptyBody;

  /// No description provided for @searchHistory.
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get searchHistory;

  /// No description provided for @library.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get library;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @noFavorites.
  ///
  /// In en, this message translates to:
  /// **'No favorites yet'**
  String get noFavorites;

  /// No description provided for @noFavoritesBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on any article to keep it here.'**
  String get noFavoritesBody;

  /// No description provided for @noOffline.
  ///
  /// In en, this message translates to:
  /// **'Nothing downloaded'**
  String get noOffline;

  /// No description provided for @noOfflineBody.
  ///
  /// In en, this message translates to:
  /// **'Download an article from its reader to read it on a plane.'**
  String get noOfflineBody;

  /// No description provided for @noHistory.
  ///
  /// In en, this message translates to:
  /// **'No reading history'**
  String get noHistory;

  /// No description provided for @noHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Articles you open will appear here with your progress.'**
  String get noHistoryBody;

  /// No description provided for @clearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear history'**
  String get clearHistory;

  /// No description provided for @favorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get favorite;

  /// No description provided for @unfavorite.
  ///
  /// In en, this message translates to:
  /// **'Remove favorite'**
  String get unfavorite;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download offline'**
  String get download;

  /// No description provided for @updateCopy.
  ///
  /// In en, this message translates to:
  /// **'Update copy'**
  String get updateCopy;

  /// No description provided for @removeOffline.
  ///
  /// In en, this message translates to:
  /// **'Remove offline copy'**
  String get removeOffline;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @openOriginal.
  ///
  /// In en, this message translates to:
  /// **'Open original'**
  String get openOriginal;

  /// No description provided for @copyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get copyLink;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @readingTheme.
  ///
  /// In en, this message translates to:
  /// **'Reading theme'**
  String get readingTheme;

  /// No description provided for @font.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get font;

  /// No description provided for @size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get size;

  /// No description provided for @lineHeight.
  ///
  /// In en, this message translates to:
  /// **'Line height'**
  String get lineHeight;

  /// No description provided for @alignment.
  ///
  /// In en, this message translates to:
  /// **'Alignment'**
  String get alignment;

  /// No description provided for @left.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get left;

  /// No description provided for @justify.
  ///
  /// In en, this message translates to:
  /// **'Justify'**
  String get justify;

  /// No description provided for @showProgress.
  ///
  /// In en, this message translates to:
  /// **'Reading progress'**
  String get showProgress;

  /// No description provided for @resetDefaults.
  ///
  /// In en, this message translates to:
  /// **'Reset to defaults'**
  String get resetDefaults;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeSepia.
  ///
  /// In en, this message translates to:
  /// **'Sepia'**
  String get themeSepia;

  /// No description provided for @themeOled.
  ///
  /// In en, this message translates to:
  /// **'OLED'**
  String get themeOled;

  /// No description provided for @fontSans.
  ///
  /// In en, this message translates to:
  /// **'Sans'**
  String get fontSans;

  /// No description provided for @fontGrotesk.
  ///
  /// In en, this message translates to:
  /// **'Grotesk'**
  String get fontGrotesk;

  /// No description provided for @fontMono.
  ///
  /// In en, this message translates to:
  /// **'Mono'**
  String get fontMono;

  /// No description provided for @fontSerif.
  ///
  /// In en, this message translates to:
  /// **'Serif'**
  String get fontSerif;

  /// No description provided for @settingsReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get settingsReading;

  /// No description provided for @settingsSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get settingsSource;

  /// No description provided for @settingsStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get settingsStorage;

  /// No description provided for @settingsGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settingsGeneral;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @primaryMirror.
  ///
  /// In en, this message translates to:
  /// **'Primary mirror'**
  String get primaryMirror;

  /// No description provided for @auto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get auto;

  /// No description provided for @automaticFallback.
  ///
  /// In en, this message translates to:
  /// **'Automatic fallback'**
  String get automaticFallback;

  /// No description provided for @testAll.
  ///
  /// In en, this message translates to:
  /// **'Test all'**
  String get testAll;

  /// No description provided for @resetHealth.
  ///
  /// In en, this message translates to:
  /// **'Reset health'**
  String get resetHealth;

  /// No description provided for @cache.
  ///
  /// In en, this message translates to:
  /// **'Cache'**
  String get cache;

  /// No description provided for @cacheBudget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get cacheBudget;

  /// No description provided for @clearCorpus.
  ///
  /// In en, this message translates to:
  /// **'Clear corpus cache'**
  String get clearCorpus;

  /// No description provided for @deleteNonFavorite.
  ///
  /// In en, this message translates to:
  /// **'Delete non-favorite articles'**
  String get deleteNonFavorite;

  /// No description provided for @deleteAllOffline.
  ///
  /// In en, this message translates to:
  /// **'Delete all offline copies'**
  String get deleteAllOffline;

  /// No description provided for @clearFeed.
  ///
  /// In en, this message translates to:
  /// **'Clear feed snapshot'**
  String get clearFeed;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @autoOpenShared.
  ///
  /// In en, this message translates to:
  /// **'Open shared links automatically'**
  String get autoOpenShared;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @credits.
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get credits;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @licenses.
  ///
  /// In en, this message translates to:
  /// **'Licenses'**
  String get licenses;

  /// No description provided for @diagnostics.
  ///
  /// In en, this message translates to:
  /// **'Copy diagnostics'**
  String get diagnostics;

  /// No description provided for @reportBug.
  ///
  /// In en, this message translates to:
  /// **'Report a bug'**
  String get reportBug;

  /// No description provided for @contentDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'fread renders articles fetched from public mirrors. Content belongs to its authors. Link back to the original.'**
  String get contentDisclaimer;

  /// No description provided for @webFallback.
  ///
  /// In en, this message translates to:
  /// **'Fallback mode'**
  String get webFallback;

  /// No description provided for @webFallbackBody.
  ///
  /// In en, this message translates to:
  /// **'Native parsing failed. Rendering follows the mirror.'**
  String get webFallbackBody;

  /// No description provided for @readOfflineCopy.
  ///
  /// In en, this message translates to:
  /// **'Read offline copy'**
  String get readOfflineCopy;

  /// No description provided for @tryAnotherMirror.
  ///
  /// In en, this message translates to:
  /// **'Try another mirror'**
  String get tryAnotherMirror;

  /// No description provided for @openInWebView.
  ///
  /// In en, this message translates to:
  /// **'Open in WebView'**
  String get openInWebView;

  /// No description provided for @offlineCopy.
  ///
  /// In en, this message translates to:
  /// **'Offline copy'**
  String get offlineCopy;

  /// No description provided for @downloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading…'**
  String get downloading;

  /// No description provided for @downloadComplete.
  ///
  /// In en, this message translates to:
  /// **'Saved for offline reading'**
  String get downloadComplete;

  /// No description provided for @downloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Download failed'**
  String get downloadFailed;

  /// No description provided for @deleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get deleted;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @removed.
  ///
  /// In en, this message translates to:
  /// **'Removed'**
  String get removed;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Cannot reach the mirror.'**
  String get errorNetwork;

  /// No description provided for @errorTimeout.
  ///
  /// In en, this message translates to:
  /// **'The connection took too long. Try again.'**
  String get errorTimeout;

  /// No description provided for @errorRateLimit.
  ///
  /// In en, this message translates to:
  /// **'The mirror is limiting requests. Wait a moment.'**
  String get errorRateLimit;

  /// No description provided for @errorMirror.
  ///
  /// In en, this message translates to:
  /// **'The mirror is having problems.'**
  String get errorMirror;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'Article not found on this mirror.'**
  String get errorNotFound;

  /// No description provided for @errorParse.
  ///
  /// In en, this message translates to:
  /// **'The page could not be read.'**
  String get errorParse;

  /// No description provided for @errorStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage is full.'**
  String get errorStorage;

  /// No description provided for @errorOfflineMissing.
  ///
  /// In en, this message translates to:
  /// **'Offline copy not found.'**
  String get errorOfflineMissing;

  /// No description provided for @errorUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get errorUnknown;

  /// No description provided for @searchProgress.
  ///
  /// In en, this message translates to:
  /// **'Searching'**
  String get searchProgress;

  /// No description provided for @urlsScanned.
  ///
  /// In en, this message translates to:
  /// **'URLs'**
  String get urlsScanned;

  /// No description provided for @hits.
  ///
  /// In en, this message translates to:
  /// **'hits'**
  String get hits;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @day7.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get day7;

  /// No description provided for @day30.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get day30;

  /// No description provided for @day90.
  ///
  /// In en, this message translates to:
  /// **'90 days'**
  String get day90;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get loadMore;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @emptyFeed.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get emptyFeed;

  /// No description provided for @minRead.
  ///
  /// In en, this message translates to:
  /// **'min read'**
  String get minRead;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// No description provided for @corpusBadge.
  ///
  /// In en, this message translates to:
  /// **'Corpus'**
  String get corpusBadge;

  /// No description provided for @verified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verified;

  /// No description provided for @unverified.
  ///
  /// In en, this message translates to:
  /// **'Unverified'**
  String get unverified;

  /// No description provided for @lastError.
  ///
  /// In en, this message translates to:
  /// **'Last error'**
  String get lastError;

  /// No description provided for @latency.
  ///
  /// In en, this message translates to:
  /// **'Latency'**
  String get latency;

  /// No description provided for @statusHealthy.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get statusHealthy;

  /// No description provided for @statusDegraded.
  ///
  /// In en, this message translates to:
  /// **'Degraded'**
  String get statusDegraded;

  /// No description provided for @statusDown.
  ///
  /// In en, this message translates to:
  /// **'Down'**
  String get statusDown;

  /// No description provided for @statusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get statusUnknown;

  /// No description provided for @articleActions.
  ///
  /// In en, this message translates to:
  /// **'Article actions'**
  String get articleActions;

  /// No description provided for @exportMarkdown.
  ///
  /// In en, this message translates to:
  /// **'Export Markdown'**
  String get exportMarkdown;

  /// No description provided for @tableOfContents.
  ///
  /// In en, this message translates to:
  /// **'Contents'**
  String get tableOfContents;

  /// No description provided for @source.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get source;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @partialResults.
  ///
  /// In en, this message translates to:
  /// **'Partial results — some sources timed out.'**
  String get partialResults;

  /// No description provided for @fontSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Font size'**
  String get fontSizeLabel;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @linkShared.
  ///
  /// In en, this message translates to:
  /// **'Link shared'**
  String get linkShared;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @smaller.
  ///
  /// In en, this message translates to:
  /// **'Smaller'**
  String get smaller;

  /// No description provided for @larger.
  ///
  /// In en, this message translates to:
  /// **'Larger'**
  String get larger;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
