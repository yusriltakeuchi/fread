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
  /// In id, this message translates to:
  /// **'fread'**
  String get appName;

  /// No description provided for @tagline.
  ///
  /// In id, this message translates to:
  /// **'Baca tanpa batas.'**
  String get tagline;

  /// No description provided for @navFeed.
  ///
  /// In id, this message translates to:
  /// **'Beranda'**
  String get navFeed;

  /// No description provided for @navSearch.
  ///
  /// In id, this message translates to:
  /// **'Cari'**
  String get navSearch;

  /// No description provided for @navLibrary.
  ///
  /// In id, this message translates to:
  /// **'Koleksi'**
  String get navLibrary;

  /// No description provided for @navSettings.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan'**
  String get navSettings;

  /// No description provided for @onboardingTitle1.
  ///
  /// In id, this message translates to:
  /// **'Baca artikel tanpa kepotong'**
  String get onboardingTitle1;

  /// No description provided for @onboardingBody1.
  ///
  /// In id, this message translates to:
  /// **'Tinggal tempel link Medium, fread bukain lewat mirror publik. Nggak perlu login, bebas iklan.'**
  String get onboardingBody1;

  /// No description provided for @onboardingShareNoteAndroid.
  ///
  /// In id, this message translates to:
  /// **'Di Android, kamu juga bisa langsung pilih \"Bagikan ke fread\" dari browser atau aplikasi lain.'**
  String get onboardingShareNoteAndroid;

  /// No description provided for @onboardingTitle2.
  ///
  /// In id, this message translates to:
  /// **'Baca lebih fokus dan nyaman'**
  String get onboardingTitle2;

  /// No description provided for @onboardingBody2.
  ///
  /// In id, this message translates to:
  /// **'Ada lima tema baca, empat pilihan font, dan tampilan yang pas di layar HP kamu.'**
  String get onboardingBody2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In id, this message translates to:
  /// **'Simpan buat dibaca offline'**
  String get onboardingTitle3;

  /// No description provided for @onboardingBody3.
  ///
  /// In id, this message translates to:
  /// **'Artikel favorit, bacaan offline, dan riwayat bacamu tersimpan rapi di HP kamu.'**
  String get onboardingBody3;

  /// No description provided for @skip.
  ///
  /// In id, this message translates to:
  /// **'Lewati'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In id, this message translates to:
  /// **'Lanjut'**
  String get next;

  /// No description provided for @start.
  ///
  /// In id, this message translates to:
  /// **'Mulai baca'**
  String get start;

  /// No description provided for @unlockTitle.
  ///
  /// In id, this message translates to:
  /// **'Buka artikel Medium'**
  String get unlockTitle;

  /// No description provided for @unlockHint.
  ///
  /// In id, this message translates to:
  /// **'medium.com/@penulis/judul'**
  String get unlockHint;

  /// No description provided for @paste.
  ///
  /// In id, this message translates to:
  /// **'Tempel'**
  String get paste;

  /// No description provided for @clear.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get clear;

  /// No description provided for @open.
  ///
  /// In id, this message translates to:
  /// **'Buka'**
  String get open;

  /// No description provided for @invalidUrl.
  ///
  /// In id, this message translates to:
  /// **'Kayaknya ini bukan link artikel Medium. Coba cek lagi ya.'**
  String get invalidUrl;

  /// No description provided for @latest.
  ///
  /// In id, this message translates to:
  /// **'Terbaru'**
  String get latest;

  /// No description provided for @trending.
  ///
  /// In id, this message translates to:
  /// **'Lagi ramai'**
  String get trending;

  /// No description provided for @thisWeek.
  ///
  /// In id, this message translates to:
  /// **'Minggu ini'**
  String get thisWeek;

  /// No description provided for @thisMonth.
  ///
  /// In id, this message translates to:
  /// **'Bulan ini'**
  String get thisMonth;

  /// No description provided for @longReads.
  ///
  /// In id, this message translates to:
  /// **'Bacaan panjang'**
  String get longReads;

  /// No description provided for @unlocked.
  ///
  /// In id, this message translates to:
  /// **'terbuka'**
  String get unlocked;

  /// No description provided for @noArticles.
  ///
  /// In id, this message translates to:
  /// **'Belum ada artikel di filter ini'**
  String get noArticles;

  /// No description provided for @noArticlesBody.
  ///
  /// In id, this message translates to:
  /// **'Coba pilih filter lain atau tarik ke bawah buat refresh.'**
  String get noArticlesBody;

  /// No description provided for @retry.
  ///
  /// In id, this message translates to:
  /// **'Coba lagi'**
  String get retry;

  /// No description provided for @switchMirror.
  ///
  /// In id, this message translates to:
  /// **'Ganti mirror'**
  String get switchMirror;

  /// No description provided for @offlineMode.
  ///
  /// In id, this message translates to:
  /// **'Lagi offline · tampilkan beranda terakhir'**
  String get offlineMode;

  /// No description provided for @staleSnapshot.
  ///
  /// In id, this message translates to:
  /// **'Data agak lama · tarik ke bawah buat refresh'**
  String get staleSnapshot;

  /// No description provided for @backendError.
  ///
  /// In id, this message translates to:
  /// **'Mirror lagi ada kendala. Sementara tampilkan beranda terakhir ya.'**
  String get backendError;

  /// No description provided for @mirrorEmptyFeed.
  ///
  /// In id, this message translates to:
  /// **'Belum ada artikel dari mirror ini.'**
  String get mirrorEmptyFeed;

  /// No description provided for @searchHint.
  ///
  /// In id, this message translates to:
  /// **'Cari judul, penulis, atau topik...'**
  String get searchHint;

  /// No description provided for @quick.
  ///
  /// In id, this message translates to:
  /// **'Cepat'**
  String get quick;

  /// No description provided for @deep.
  ///
  /// In id, this message translates to:
  /// **'Mendalam'**
  String get deep;

  /// No description provided for @corpus.
  ///
  /// In id, this message translates to:
  /// **'Arsip'**
  String get corpus;

  /// No description provided for @quickHint.
  ///
  /// In id, this message translates to:
  /// **'Cari cepat di judul, penulis, publikasi, dan ringkasan.'**
  String get quickHint;

  /// No description provided for @deepHint.
  ///
  /// In id, this message translates to:
  /// **'Cari sampai ke isi 60 artikel teratas.'**
  String get deepHint;

  /// No description provided for @deepCostWarning.
  ///
  /// In id, this message translates to:
  /// **'Pencarian ini cek sampai 60 artikel, jadi mungkin agak lama dan pakai lebih banyak kuota.'**
  String get deepCostWarning;

  /// No description provided for @corpusHint.
  ///
  /// In id, this message translates to:
  /// **'Cari dari arsip sitemap publik Medium lewat judul URL.'**
  String get corpusHint;

  /// No description provided for @corpusAllConfirmTitle.
  ///
  /// In id, this message translates to:
  /// **'Cari di semua arsip?'**
  String get corpusAllConfirmTitle;

  /// No description provided for @corpusAllConfirmBody.
  ///
  /// In id, this message translates to:
  /// **'Pilihan Semua bakal ngecek puluhan ribu link dari banyak sitemap harian. Tetap lanjut?'**
  String get corpusAllConfirmBody;

  /// No description provided for @exploreLatest.
  ///
  /// In id, this message translates to:
  /// **'Lihat yang terbaru'**
  String get exploreLatest;

  /// No description provided for @reloadIndex.
  ///
  /// In id, this message translates to:
  /// **'Refresh daftar'**
  String get reloadIndex;

  /// No description provided for @fetchRealTitles.
  ///
  /// In id, this message translates to:
  /// **'Muat judul asli'**
  String get fetchRealTitles;

  /// No description provided for @customRange.
  ///
  /// In id, this message translates to:
  /// **'Pilih tanggal'**
  String get customRange;

  /// No description provided for @sitemapsLabel.
  ///
  /// In id, this message translates to:
  /// **'sitemap'**
  String get sitemapsLabel;

  /// No description provided for @sitemapErrorsLabel.
  ///
  /// In id, this message translates to:
  /// **'error'**
  String get sitemapErrorsLabel;

  /// No description provided for @cancel.
  ///
  /// In id, this message translates to:
  /// **'Batal'**
  String get cancel;

  /// No description provided for @searchEmpty.
  ///
  /// In id, this message translates to:
  /// **'Artikelnya nggak ketemu'**
  String get searchEmpty;

  /// No description provided for @searchEmptyBody.
  ///
  /// In id, this message translates to:
  /// **'Coba ubah kata kuncinya atau pakai mode Mendalam.'**
  String get searchEmptyBody;

  /// No description provided for @searchHistory.
  ///
  /// In id, this message translates to:
  /// **'Terakhir dicari'**
  String get searchHistory;

  /// No description provided for @library.
  ///
  /// In id, this message translates to:
  /// **'Koleksi'**
  String get library;

  /// No description provided for @favorites.
  ///
  /// In id, this message translates to:
  /// **'Favorit'**
  String get favorites;

  /// No description provided for @offline.
  ///
  /// In id, this message translates to:
  /// **'Offline'**
  String get offline;

  /// No description provided for @history.
  ///
  /// In id, this message translates to:
  /// **'Riwayat'**
  String get history;

  /// No description provided for @noFavorites.
  ///
  /// In id, this message translates to:
  /// **'Belum ada artikel favorit'**
  String get noFavorites;

  /// No description provided for @noFavoritesBody.
  ///
  /// In id, this message translates to:
  /// **'Tap ikon hati di artikel yang kamu suka biar tersimpan di sini.'**
  String get noFavoritesBody;

  /// No description provided for @noOffline.
  ///
  /// In id, this message translates to:
  /// **'Belum ada bacaan offline'**
  String get noOffline;

  /// No description provided for @noOfflineBody.
  ///
  /// In id, this message translates to:
  /// **'Simpan artikel pas lagi baca biar tetap bisa dibuka walau tanpa sinyal.'**
  String get noOfflineBody;

  /// No description provided for @noHistory.
  ///
  /// In id, this message translates to:
  /// **'Belum ada riwayat baca'**
  String get noHistory;

  /// No description provided for @noHistoryBody.
  ///
  /// In id, this message translates to:
  /// **'Artikel yang pernah kamu buka bakal muncul di sini lengkap dengan progres bacanya.'**
  String get noHistoryBody;

  /// No description provided for @clearHistory.
  ///
  /// In id, this message translates to:
  /// **'Hapus riwayat'**
  String get clearHistory;

  /// No description provided for @clearHistoryConfirm.
  ///
  /// In id, this message translates to:
  /// **'Yakin mau hapus semua riwayat baca?'**
  String get clearHistoryConfirm;

  /// No description provided for @sortRecentlySaved.
  ///
  /// In id, this message translates to:
  /// **'Terbaru disimpan'**
  String get sortRecentlySaved;

  /// No description provided for @sortRecentlyPublished.
  ///
  /// In id, this message translates to:
  /// **'Terbaru tayang'**
  String get sortRecentlyPublished;

  /// No description provided for @sortTitleAsc.
  ///
  /// In id, this message translates to:
  /// **'Judul A-Z'**
  String get sortTitleAsc;

  /// No description provided for @sortReadingTime.
  ///
  /// In id, this message translates to:
  /// **'Waktu baca'**
  String get sortReadingTime;

  /// No description provided for @deleteOfflineTooTitle.
  ///
  /// In id, this message translates to:
  /// **'Hapus bacaan offline-nya sekalian?'**
  String get deleteOfflineTooTitle;

  /// No description provided for @deleteOfflineTooBody.
  ///
  /// In id, this message translates to:
  /// **'Artikel ini juga tersimpan buat baca offline. Mau dihapus sekalian?'**
  String get deleteOfflineTooBody;

  /// No description provided for @keepOffline.
  ///
  /// In id, this message translates to:
  /// **'Tetap simpan'**
  String get keepOffline;

  /// No description provided for @favorite.
  ///
  /// In id, this message translates to:
  /// **'Favorit'**
  String get favorite;

  /// No description provided for @unfavorite.
  ///
  /// In id, this message translates to:
  /// **'Hapus dari favorit'**
  String get unfavorite;

  /// No description provided for @download.
  ///
  /// In id, this message translates to:
  /// **'Simpan offline'**
  String get download;

  /// No description provided for @fullSizeImages.
  ///
  /// In id, this message translates to:
  /// **'Simpan gambar resolusi penuh'**
  String get fullSizeImages;

  /// No description provided for @updateCopy.
  ///
  /// In id, this message translates to:
  /// **'Perbarui versi offline'**
  String get updateCopy;

  /// No description provided for @removeOffline.
  ///
  /// In id, this message translates to:
  /// **'Hapus dari offline'**
  String get removeOffline;

  /// No description provided for @share.
  ///
  /// In id, this message translates to:
  /// **'Bagikan'**
  String get share;

  /// No description provided for @shareOriginal.
  ///
  /// In id, this message translates to:
  /// **'Bagikan link Medium asli'**
  String get shareOriginal;

  /// No description provided for @shareMirror.
  ///
  /// In id, this message translates to:
  /// **'Bagikan link mirror'**
  String get shareMirror;

  /// No description provided for @openOriginal.
  ///
  /// In id, this message translates to:
  /// **'Buka di Medium'**
  String get openOriginal;

  /// No description provided for @openInMirror.
  ///
  /// In id, this message translates to:
  /// **'Buka di mirror'**
  String get openInMirror;

  /// No description provided for @openInBrowser.
  ///
  /// In id, this message translates to:
  /// **'Buka di browser'**
  String get openInBrowser;

  /// No description provided for @copyLink.
  ///
  /// In id, this message translates to:
  /// **'Salin link'**
  String get copyLink;

  /// No description provided for @copyMirrorLink.
  ///
  /// In id, this message translates to:
  /// **'Salin link mirror'**
  String get copyMirrorLink;

  /// No description provided for @linkCopied.
  ///
  /// In id, this message translates to:
  /// **'Link berhasil disalin'**
  String get linkCopied;

  /// No description provided for @shareImageLink.
  ///
  /// In id, this message translates to:
  /// **'Bagikan link gambar'**
  String get shareImageLink;

  /// No description provided for @unrecognizedLink.
  ///
  /// In id, this message translates to:
  /// **'Link ini nggak dikenali sebagai artikel Medium.'**
  String get unrecognizedLink;

  /// No description provided for @appearance.
  ///
  /// In id, this message translates to:
  /// **'Tampilan baca'**
  String get appearance;

  /// No description provided for @readingTheme.
  ///
  /// In id, this message translates to:
  /// **'Tema baca'**
  String get readingTheme;

  /// No description provided for @font.
  ///
  /// In id, this message translates to:
  /// **'Font'**
  String get font;

  /// No description provided for @size.
  ///
  /// In id, this message translates to:
  /// **'Ukuran'**
  String get size;

  /// No description provided for @lineHeight.
  ///
  /// In id, this message translates to:
  /// **'Jarak baris'**
  String get lineHeight;

  /// No description provided for @alignment.
  ///
  /// In id, this message translates to:
  /// **'Rata teks'**
  String get alignment;

  /// No description provided for @left.
  ///
  /// In id, this message translates to:
  /// **'Rata kiri'**
  String get left;

  /// No description provided for @justify.
  ///
  /// In id, this message translates to:
  /// **'Rata kanan-kiri'**
  String get justify;

  /// No description provided for @showProgress.
  ///
  /// In id, this message translates to:
  /// **'Progres baca'**
  String get showProgress;

  /// No description provided for @resetDefaults.
  ///
  /// In id, this message translates to:
  /// **'Reset ke awal'**
  String get resetDefaults;

  /// No description provided for @previewParagraph1.
  ///
  /// In id, this message translates to:
  /// **'Baca artikel itu enaknya tenang. Paragraf butuh ruang yang lega di kiri dan kanan biar mata nggak cepat capek sebelum selesai baca.'**
  String get previewParagraph1;

  /// No description provided for @previewParagraph2.
  ///
  /// In id, this message translates to:
  /// **'Pilihan font yang pas bikin kamu bisa fokus ke isi tulisan, tanpa banner, tanpa iklan, dan tanpa tampilan yang bikin distraksi.'**
  String get previewParagraph2;

  /// No description provided for @themeSystem.
  ///
  /// In id, this message translates to:
  /// **'Sistem'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In id, this message translates to:
  /// **'Terang'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In id, this message translates to:
  /// **'Gelap'**
  String get themeDark;

  /// No description provided for @themeSepia.
  ///
  /// In id, this message translates to:
  /// **'Sepia'**
  String get themeSepia;

  /// No description provided for @themeOled.
  ///
  /// In id, this message translates to:
  /// **'OLED'**
  String get themeOled;

  /// No description provided for @fontSans.
  ///
  /// In id, this message translates to:
  /// **'Sans'**
  String get fontSans;

  /// No description provided for @fontGrotesk.
  ///
  /// In id, this message translates to:
  /// **'Grotesk'**
  String get fontGrotesk;

  /// No description provided for @fontMono.
  ///
  /// In id, this message translates to:
  /// **'Mono'**
  String get fontMono;

  /// No description provided for @fontSerif.
  ///
  /// In id, this message translates to:
  /// **'Serif'**
  String get fontSerif;

  /// No description provided for @settingsReading.
  ///
  /// In id, this message translates to:
  /// **'Tampilan baca'**
  String get settingsReading;

  /// No description provided for @settingsSource.
  ///
  /// In id, this message translates to:
  /// **'Sumber'**
  String get settingsSource;

  /// No description provided for @settingsStorage.
  ///
  /// In id, this message translates to:
  /// **'Penyimpanan'**
  String get settingsStorage;

  /// No description provided for @settingsGeneral.
  ///
  /// In id, this message translates to:
  /// **'Umum'**
  String get settingsGeneral;

  /// No description provided for @settingsAbout.
  ///
  /// In id, this message translates to:
  /// **'Tentang'**
  String get settingsAbout;

  /// No description provided for @primaryMirror.
  ///
  /// In id, this message translates to:
  /// **'Mirror utama'**
  String get primaryMirror;

  /// No description provided for @auto.
  ///
  /// In id, this message translates to:
  /// **'Otomatis'**
  String get auto;

  /// No description provided for @automaticFallback.
  ///
  /// In id, this message translates to:
  /// **'Pindah mirror otomatis'**
  String get automaticFallback;

  /// No description provided for @mirrorDisclaimer.
  ///
  /// In id, this message translates to:
  /// **'Mirror pihak ketiga bisa berubah atau gangguan sewaktu-waktu. Aktifkan pindah mirror otomatis biar langsung dialihkan kalau ada kendala.'**
  String get mirrorDisclaimer;

  /// No description provided for @mirrorDownWarning.
  ///
  /// In id, this message translates to:
  /// **'Mirror ini lagi ditandai gangguan, tapi tetap bakal dicoba dulu ya.'**
  String get mirrorDownWarning;

  /// No description provided for @testAll.
  ///
  /// In id, this message translates to:
  /// **'Cek semua'**
  String get testAll;

  /// No description provided for @testMirror.
  ///
  /// In id, this message translates to:
  /// **'Cek mirror'**
  String get testMirror;

  /// No description provided for @resetHealth.
  ///
  /// In id, this message translates to:
  /// **'Reset status mirror'**
  String get resetHealth;

  /// No description provided for @webBadge.
  ///
  /// In id, this message translates to:
  /// **'WEB'**
  String get webBadge;

  /// No description provided for @cache.
  ///
  /// In id, this message translates to:
  /// **'Cache'**
  String get cache;

  /// No description provided for @cacheBudget.
  ///
  /// In id, this message translates to:
  /// **'Batas cache'**
  String get cacheBudget;

  /// No description provided for @storageSummary.
  ///
  /// In id, this message translates to:
  /// **'Ringkasan penyimpanan'**
  String get storageSummary;

  /// No description provided for @storageArticles.
  ///
  /// In id, this message translates to:
  /// **'Artikel offline'**
  String get storageArticles;

  /// No description provided for @storageImages.
  ///
  /// In id, this message translates to:
  /// **'Gambar offline'**
  String get storageImages;

  /// No description provided for @storageCorpus.
  ///
  /// In id, this message translates to:
  /// **'Cache arsip'**
  String get storageCorpus;

  /// No description provided for @storageFeed.
  ///
  /// In id, this message translates to:
  /// **'Cache beranda'**
  String get storageFeed;

  /// No description provided for @storageFavoritesSafeNote.
  ///
  /// In id, this message translates to:
  /// **'Tenang, artikel favorit nggak bakal ikut kehapus otomatis dari sini.'**
  String get storageFavoritesSafeNote;

  /// No description provided for @clearCorpus.
  ///
  /// In id, this message translates to:
  /// **'Bersihkan cache arsip'**
  String get clearCorpus;

  /// No description provided for @deleteNonFavorite.
  ///
  /// In id, this message translates to:
  /// **'Hapus bacaan non-favorit'**
  String get deleteNonFavorite;

  /// No description provided for @deleteAllOffline.
  ///
  /// In id, this message translates to:
  /// **'Hapus semua bacaan offline'**
  String get deleteAllOffline;

  /// No description provided for @clearFeed.
  ///
  /// In id, this message translates to:
  /// **'Bersihkan cache beranda'**
  String get clearFeed;

  /// No description provided for @language.
  ///
  /// In id, this message translates to:
  /// **'Bahasa'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In id, this message translates to:
  /// **'Ikuti sistem'**
  String get languageSystem;

  /// No description provided for @autoOpenShared.
  ///
  /// In id, this message translates to:
  /// **'Langsung buka link yang dibagikan'**
  String get autoOpenShared;

  /// No description provided for @about.
  ///
  /// In id, this message translates to:
  /// **'Tentang'**
  String get about;

  /// No description provided for @version.
  ///
  /// In id, this message translates to:
  /// **'Versi'**
  String get version;

  /// No description provided for @credits.
  ///
  /// In id, this message translates to:
  /// **'Kredit'**
  String get credits;

  /// No description provided for @creditsSummary.
  ///
  /// In id, this message translates to:
  /// **'Freedium · Medium Sitemap · Flutter & proyek sumber terbuka · Space Grotesk, Ubuntu, Space Mono, Literata'**
  String get creditsSummary;

  /// No description provided for @support.
  ///
  /// In id, this message translates to:
  /// **'Bantuan'**
  String get support;

  /// No description provided for @supportDialogBody.
  ///
  /// In id, this message translates to:
  /// **'Suka pakai fread? Kamu bisa kasih rating, laporin bug, atau hubungi kami lewat email.'**
  String get supportDialogBody;

  /// No description provided for @rateApp.
  ///
  /// In id, this message translates to:
  /// **'Kasih rating'**
  String get rateApp;

  /// No description provided for @licenses.
  ///
  /// In id, this message translates to:
  /// **'Lisensi'**
  String get licenses;

  /// No description provided for @diagnostics.
  ///
  /// In id, this message translates to:
  /// **'Salin info diagnostik'**
  String get diagnostics;

  /// No description provided for @diagnosticsCopied.
  ///
  /// In id, this message translates to:
  /// **'Info diagnostik disalin'**
  String get diagnosticsCopied;

  /// No description provided for @reportBug.
  ///
  /// In id, this message translates to:
  /// **'Laporin bug'**
  String get reportBug;

  /// No description provided for @contentDisclaimer.
  ///
  /// In id, this message translates to:
  /// **'fread cuma menampilkan artikel dari mirror publik. Hak cipta tetap milik penulis aslinya.'**
  String get contentDisclaimer;

  /// No description provided for @webFallback.
  ///
  /// In id, this message translates to:
  /// **'Tampilan web'**
  String get webFallback;

  /// No description provided for @webFallbackBody.
  ///
  /// In id, this message translates to:
  /// **'Lagi pakai tampilan web langsung dari mirror.'**
  String get webFallbackBody;

  /// No description provided for @externalHostPrompt.
  ///
  /// In id, this message translates to:
  /// **'Link ini mengarah ke situs di luar mirror. Mau dibuka di browser aja?'**
  String get externalHostPrompt;

  /// No description provided for @readOfflineCopy.
  ///
  /// In id, this message translates to:
  /// **'Baca versi offline'**
  String get readOfflineCopy;

  /// No description provided for @tryAnotherMirror.
  ///
  /// In id, this message translates to:
  /// **'Coba mirror lain'**
  String get tryAnotherMirror;

  /// No description provided for @openInWebView.
  ///
  /// In id, this message translates to:
  /// **'Buka di WebView'**
  String get openInWebView;

  /// No description provided for @offlineCopy.
  ///
  /// In id, this message translates to:
  /// **'Versi offline'**
  String get offlineCopy;

  /// No description provided for @offlineActionUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Nggak bisa dipakai pas lagi offline'**
  String get offlineActionUnavailable;

  /// No description provided for @downloading.
  ///
  /// In id, this message translates to:
  /// **'Lagi nyimpan...'**
  String get downloading;

  /// No description provided for @downloadComplete.
  ///
  /// In id, this message translates to:
  /// **'Siap dibaca offline'**
  String get downloadComplete;

  /// No description provided for @downloadFailed.
  ///
  /// In id, this message translates to:
  /// **'Gagal menyimpan artikel'**
  String get downloadFailed;

  /// No description provided for @deleted.
  ///
  /// In id, this message translates to:
  /// **'Sudah dihapus'**
  String get deleted;

  /// No description provided for @undo.
  ///
  /// In id, this message translates to:
  /// **'Batalin'**
  String get undo;

  /// No description provided for @saved.
  ///
  /// In id, this message translates to:
  /// **'Tersimpan'**
  String get saved;

  /// No description provided for @removed.
  ///
  /// In id, this message translates to:
  /// **'Sudah dihapus'**
  String get removed;

  /// No description provided for @errorNetwork.
  ///
  /// In id, this message translates to:
  /// **'Nggak bisa nyambung ke mirror. Coba cek koneksi kamu ya.'**
  String get errorNetwork;

  /// No description provided for @errorTimeout.
  ///
  /// In id, this message translates to:
  /// **'Koneksinya kelamaan. Coba lagi sebentar ya.'**
  String get errorTimeout;

  /// No description provided for @errorRateLimit.
  ///
  /// In id, this message translates to:
  /// **'Mirror lagi ramai, tunggu sebentar sebelum coba lagi ya.'**
  String get errorRateLimit;

  /// No description provided for @errorMirror.
  ///
  /// In id, this message translates to:
  /// **'Mirror-nya lagi gangguan. Coba ganti ke mirror lain.'**
  String get errorMirror;

  /// No description provided for @errorNotFound.
  ///
  /// In id, this message translates to:
  /// **'Artikelnya nggak ketemu di mirror ini.'**
  String get errorNotFound;

  /// No description provided for @errorParse.
  ///
  /// In id, this message translates to:
  /// **'Halamannya gagal dimuat. Coba mirror lain atau buka di WebView.'**
  String get errorParse;

  /// No description provided for @errorStorage.
  ///
  /// In id, this message translates to:
  /// **'Memori HP kamu penuh. Hapus sebagian bacaan offline dulu ya.'**
  String get errorStorage;

  /// No description provided for @errorOfflineMissing.
  ///
  /// In id, this message translates to:
  /// **'Versi offline artikel ini nggak ketemu.'**
  String get errorOfflineMissing;

  /// No description provided for @errorUnknown.
  ///
  /// In id, this message translates to:
  /// **'Ada kendala teknis. Coba lagi sebentar ya.'**
  String get errorUnknown;

  /// No description provided for @rateLimitWait.
  ///
  /// In id, this message translates to:
  /// **'Tunggu {seconds} dtk lagi'**
  String rateLimitWait(int seconds);

  /// No description provided for @resumeFrom.
  ///
  /// In id, this message translates to:
  /// **'Lanjut baca dari {percent}%?'**
  String resumeFrom(int percent);

  /// No description provided for @resumeAction.
  ///
  /// In id, this message translates to:
  /// **'Lanjut'**
  String get resumeAction;

  /// No description provided for @unknownAuthor.
  ///
  /// In id, this message translates to:
  /// **'Tanpa nama penulis'**
  String get unknownAuthor;

  /// No description provided for @searchProgress.
  ///
  /// In id, this message translates to:
  /// **'Lagi nyari'**
  String get searchProgress;

  /// No description provided for @urlsScanned.
  ///
  /// In id, this message translates to:
  /// **'URL'**
  String get urlsScanned;

  /// No description provided for @hits.
  ///
  /// In id, this message translates to:
  /// **'hasil'**
  String get hits;

  /// No description provided for @days.
  ///
  /// In id, this message translates to:
  /// **'hari'**
  String get days;

  /// No description provided for @day7.
  ///
  /// In id, this message translates to:
  /// **'7 hari'**
  String get day7;

  /// No description provided for @day30.
  ///
  /// In id, this message translates to:
  /// **'30 hari'**
  String get day30;

  /// No description provided for @day90.
  ///
  /// In id, this message translates to:
  /// **'90 hari'**
  String get day90;

  /// No description provided for @all.
  ///
  /// In id, this message translates to:
  /// **'Semua'**
  String get all;

  /// No description provided for @loadMore.
  ///
  /// In id, this message translates to:
  /// **'Tampilkan lagi'**
  String get loadMore;

  /// No description provided for @seeAll.
  ///
  /// In id, this message translates to:
  /// **'Lihat semua'**
  String get seeAll;

  /// No description provided for @emptyFeed.
  ///
  /// In id, this message translates to:
  /// **'Belum ada artikel di sini'**
  String get emptyFeed;

  /// No description provided for @minRead.
  ///
  /// In id, this message translates to:
  /// **'menit baca'**
  String get minRead;

  /// No description provided for @free.
  ///
  /// In id, this message translates to:
  /// **'Gratis'**
  String get free;

  /// No description provided for @corpusBadge.
  ///
  /// In id, this message translates to:
  /// **'Arsip'**
  String get corpusBadge;

  /// No description provided for @verified.
  ///
  /// In id, this message translates to:
  /// **'Terverifikasi'**
  String get verified;

  /// No description provided for @unverified.
  ///
  /// In id, this message translates to:
  /// **'Belum terverifikasi'**
  String get unverified;

  /// No description provided for @matchTitle.
  ///
  /// In id, this message translates to:
  /// **'JUDUL'**
  String get matchTitle;

  /// No description provided for @matchAuthor.
  ///
  /// In id, this message translates to:
  /// **'PENULIS'**
  String get matchAuthor;

  /// No description provided for @matchCollection.
  ///
  /// In id, this message translates to:
  /// **'PUBLIKASI'**
  String get matchCollection;

  /// No description provided for @matchSummary.
  ///
  /// In id, this message translates to:
  /// **'RINGKASAN'**
  String get matchSummary;

  /// No description provided for @matchSlug.
  ///
  /// In id, this message translates to:
  /// **'SLUG'**
  String get matchSlug;

  /// No description provided for @matchBody.
  ///
  /// In id, this message translates to:
  /// **'ISI'**
  String get matchBody;

  /// No description provided for @lastError.
  ///
  /// In id, this message translates to:
  /// **'Error terakhir'**
  String get lastError;

  /// No description provided for @latency.
  ///
  /// In id, this message translates to:
  /// **'Latensi'**
  String get latency;

  /// No description provided for @statusHealthy.
  ///
  /// In id, this message translates to:
  /// **'Lancar'**
  String get statusHealthy;

  /// No description provided for @statusDegraded.
  ///
  /// In id, this message translates to:
  /// **'Agak lambat'**
  String get statusDegraded;

  /// No description provided for @statusDown.
  ///
  /// In id, this message translates to:
  /// **'Gangguan'**
  String get statusDown;

  /// No description provided for @statusUnknown.
  ///
  /// In id, this message translates to:
  /// **'Belum dicek'**
  String get statusUnknown;

  /// No description provided for @articleActions.
  ///
  /// In id, this message translates to:
  /// **'Pilihan artikel'**
  String get articleActions;

  /// No description provided for @export.
  ///
  /// In id, this message translates to:
  /// **'Ekspor'**
  String get export;

  /// No description provided for @exportMarkdown.
  ///
  /// In id, this message translates to:
  /// **'Ekspor Markdown'**
  String get exportMarkdown;

  /// No description provided for @copyMarkdown.
  ///
  /// In id, this message translates to:
  /// **'Salin Markdown'**
  String get copyMarkdown;

  /// No description provided for @copyMarkdownNoImages.
  ///
  /// In id, this message translates to:
  /// **'Salin Markdown (tanpa gambar)'**
  String get copyMarkdownNoImages;

  /// No description provided for @copyPlainText.
  ///
  /// In id, this message translates to:
  /// **'Salin teks polos'**
  String get copyPlainText;

  /// No description provided for @copyHtml.
  ///
  /// In id, this message translates to:
  /// **'Salin HTML'**
  String get copyHtml;

  /// No description provided for @shareMarkdownFile.
  ///
  /// In id, this message translates to:
  /// **'Bagikan file .md'**
  String get shareMarkdownFile;

  /// No description provided for @shareHtmlFile.
  ///
  /// In id, this message translates to:
  /// **'Bagikan file .html'**
  String get shareHtmlFile;

  /// No description provided for @includeMetadata.
  ///
  /// In id, this message translates to:
  /// **'Sertakan metadata YAML'**
  String get includeMetadata;

  /// No description provided for @copied.
  ///
  /// In id, this message translates to:
  /// **'Berhasil disalin'**
  String get copied;

  /// No description provided for @tableOfContents.
  ///
  /// In id, this message translates to:
  /// **'Daftar isi'**
  String get tableOfContents;

  /// No description provided for @source.
  ///
  /// In id, this message translates to:
  /// **'Sumber'**
  String get source;

  /// No description provided for @more.
  ///
  /// In id, this message translates to:
  /// **'Lainnya'**
  String get more;

  /// No description provided for @search.
  ///
  /// In id, this message translates to:
  /// **'Cari'**
  String get search;

  /// No description provided for @partialResults.
  ///
  /// In id, this message translates to:
  /// **'Hasil belum lengkap karena pencarian dibatalkan atau sebagian sumber terlalu lama merespons.'**
  String get partialResults;

  /// No description provided for @fontSizeLabel.
  ///
  /// In id, this message translates to:
  /// **'Ukuran font'**
  String get fontSizeLabel;

  /// No description provided for @back.
  ///
  /// In id, this message translates to:
  /// **'Kembali'**
  String get back;

  /// No description provided for @close.
  ///
  /// In id, this message translates to:
  /// **'Tutup'**
  String get close;

  /// No description provided for @linkShared.
  ///
  /// In id, this message translates to:
  /// **'Ada link yang dibagikan'**
  String get linkShared;

  /// No description provided for @delete.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get delete;

  /// No description provided for @smaller.
  ///
  /// In id, this message translates to:
  /// **'Perkecil'**
  String get smaller;

  /// No description provided for @larger.
  ///
  /// In id, this message translates to:
  /// **'Perbesar'**
  String get larger;

  /// No description provided for @confirm.
  ///
  /// In id, this message translates to:
  /// **'Ya, lanjut'**
  String get confirm;

  /// No description provided for @noImages.
  ///
  /// In id, this message translates to:
  /// **'Nggak ada gambar di artikel ini'**
  String get noImages;

  /// No description provided for @pasteClipboardLink.
  ///
  /// In id, this message translates to:
  /// **'Tempel link dari clipboard'**
  String get pasteClipboardLink;

  /// No description provided for @moreOptions.
  ///
  /// In id, this message translates to:
  /// **'Atur lebih lengkap'**
  String get moreOptions;

  /// No description provided for @mirrorBehavior.
  ///
  /// In id, this message translates to:
  /// **'Cara kerja'**
  String get mirrorBehavior;

  /// No description provided for @copyCode.
  ///
  /// In id, this message translates to:
  /// **'Salin'**
  String get copyCode;

  /// No description provided for @copiedShort.
  ///
  /// In id, this message translates to:
  /// **'Tersalin'**
  String get copiedShort;

  /// No description provided for @forward.
  ///
  /// In id, this message translates to:
  /// **'Maju'**
  String get forward;

  /// No description provided for @inAppBrowser.
  ///
  /// In id, this message translates to:
  /// **'Browser'**
  String get inAppBrowser;

  /// No description provided for @pageLoadError.
  ///
  /// In id, this message translates to:
  /// **'Halamannya nggak bisa dibuka. Coba cek koneksi atau buka di browser luar.'**
  String get pageLoadError;

  /// No description provided for @author.
  ///
  /// In id, this message translates to:
  /// **'Pembuat'**
  String get author;

  /// No description provided for @github.
  ///
  /// In id, this message translates to:
  /// **'GitHub'**
  String get github;

  /// No description provided for @followDeviceLanguage.
  ///
  /// In id, this message translates to:
  /// **'Ikuti bahasa perangkat'**
  String get followDeviceLanguage;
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
