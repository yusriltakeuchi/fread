import 'package:flutter/widgets.dart';
import 'package:fread/core/networks/failure.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/l10n/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  /// Maps a domain [Failure.code] to a localized user-facing message.
  /// Never exposes raw technical error strings (`FEATURES.md §19`, `ARCHITECTURE.md §9`).
  String failureMessage(Failure failure) => l10n.failureMessage(failure);
}

extension AppLocalizationsX on AppLocalizations {
  String failureMessage(Failure failure) => switch (failure.code) {
    ErrorCode.networkError => errorNetwork,
    ErrorCode.networkTimeout => errorTimeout,
    ErrorCode.rateLimited => errorRateLimit,
    ErrorCode.mirrorUnavailable => errorMirror,
    ErrorCode.articleNotFound => errorNotFound,
    ErrorCode.parseFailed => errorParse,
    ErrorCode.invalidUrl => invalidUrl,
    ErrorCode.offlineMissing => errorOfflineMissing,
    ErrorCode.storageFull => errorStorage,
    ErrorCode.cacheMiss => emptyFeed,
    ErrorCode.cancelled => cancel,
    ErrorCode.shareUnsupported => unrecognizedLink,
    ErrorCode.unknown => errorUnknown,
  };

  String matchKindLabel(SearchMatchKind kind) => switch (kind) {
    SearchMatchKind.title => matchTitle,
    SearchMatchKind.creator => matchAuthor,
    SearchMatchKind.collection => matchCollection,
    SearchMatchKind.excerpt => matchSummary,
    SearchMatchKind.slug => matchSlug,
    SearchMatchKind.body => matchBody,
    SearchMatchKind.verified => verified.toUpperCase(),
  };

  String sortOrderLabel(SortOrder order) => switch (order) {
    SortOrder.recentlySaved => sortRecentlySaved,
    SortOrder.recentlyPublished => sortRecentlyPublished,
    SortOrder.titleAsc => sortTitleAsc,
    SortOrder.readingTimeDesc => sortReadingTime,
  };

  String mirrorStatusLabel(MirrorStatus status) => switch (status) {
    MirrorStatus.healthy => statusHealthy,
    MirrorStatus.degraded => statusDegraded,
    MirrorStatus.down => statusDown,
    MirrorStatus.unknown => statusUnknown,
  };
}
