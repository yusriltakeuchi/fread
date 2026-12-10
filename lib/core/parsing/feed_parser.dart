import 'dart:math' as math;

import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/networks/exceptions.dart';
import 'package:fread/core/parsing/devalue_parser.dart';
import 'package:fread/core/parsing/svelte_payload.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/feed/feed_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';

final RegExp _unlockedPattern = RegExp(r'unlockedCount\s*:\s*(\d+)');

abstract final class FeedParser {
  /// Parses the SvelteKit home page into a feed snapshot.
  static FeedSnapshotEntity parse(
    String html, {
    String baseUrl = Endpoint.mirrorBase,
  }) {
    final unlockedMatch = _unlockedPattern.firstMatch(html);
    final unlocked = unlockedMatch == null
        ? null
        : int.tryParse(unlockedMatch.group(1) ?? '');

    var rawItems = <dynamic>[];
    var rawRandom = <dynamic>[];
    var isEmpty = false;
    String? backendError;

    try {
      final payload = extractStreamedPayload(html);
      if (payload is List && payload.isNotEmpty) {
        final data = payload.first;
        if (data is Map) {
          rawItems = _asList(data['items']);
          rawRandom = _asList(data['randomItems']);
          isEmpty = data['isFeedEmpty'] == true;
          final error = data['backendError'];
          backendError = error == null || error == false
              ? null
              : cleanText(error.toString());
        }
      }
    } on DevalueException {
      rawItems = extractCardArrays(html);
    }

    final items = dedupeCards(
      rawItems
          .map((raw) => cardFromFeed(raw, baseUrl))
          .whereType<ArticleCardEntity>(),
    );
    final randomItems = dedupeCards(
      rawRandom
          .map((raw) => cardFromFeed(raw, baseUrl))
          .whereType<ArticleCardEntity>(),
    );

    if (items.isEmpty && !isEmpty) {
      throw const ParseException(
        'The home page did not contain any article cards. '
        'The mirror markup may have changed.',
      );
    }

    return FeedSnapshotEntity(
      items: items,
      randomItems: randomItems,
      unlockedCount: unlocked,
      fetchedAt: DateTime.now().toUtc(),
      isEmpty: isEmpty,
      backendError: backendError,
    );
  }

  /// Converts one raw SvelteKit card; returns `null` for filler cards.
  static ArticleCardEntity? cardFromFeed(
    dynamic raw, [
    String baseUrl = Endpoint.mirrorBase,
  ]) {
    if (raw is! Map) return null;
    final rawCardType = raw['cardType'];
    final cardType = rawCardType == null ? 'standard' : '$rawCardType'.trim();
    final slug = '${raw['slug'] ?? ''}'.trim();
    if (cardType == 'quote' || cardType == 'stat' || slug.isEmpty) return null;

    final collection = raw['collection'];
    final collectionName = collection is Map
        ? cleanText(collection['name'])
        : '';

    return ArticleCardEntity(
      slug: slug,
      title: cleanText(raw['title']).ifEmpty('(untitled)'),
      url:
          '${baseUrl.replaceAll(RegExp(r'/+$'), '')}/${slug.replaceFirst(RegExp(r'^/+'), '')}',
      excerpt: cleanText(raw['excerpt']),
      creator: cleanText(raw['creator']),
      collection: collectionName,
      readingTime: parseCountValue(raw['readingTime']),
      publishedAt: parseDateTime(raw['publishedAt']),
      imageUrl: absoluteUrl(baseUrl, raw['imageUrl']),
      cardType: cardType.isEmpty ? 'standard' : cardType,
      source: ArticleSource.feed,
    );
  }

  static List<dynamic> _asList(dynamic value) =>
      value is List ? value : const <dynamic>[];

  /// Cheap deterministic page slice used by `FeedViewEntity`.
  static List<ArticleCardEntity> page(
    List<ArticleCardEntity> cards, {
    int page = 1,
    int perPage = Endpoint.feedPerPage,
  }) {
    final safePerPage = math.max(1, perPage);
    final start = ((math.max(1, page) - 1) * safePerPage).clamp(
      0,
      cards.length,
    );
    final end = math.min(start + safePerPage, cards.length);
    return cards.sublist(start, end);
  }
}

extension on String {
  String ifEmpty(String fallback) => isEmpty ? fallback : this;
}
