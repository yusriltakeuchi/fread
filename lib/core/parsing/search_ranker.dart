import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/enums/app_enums.dart';

const int _maxTermCacheEntries = 256;
final Map<String, RegExp> _termCache = {};

RegExp termPattern(String term) {
  final cached = _termCache[term];
  if (cached != null) return cached;
  if (_termCache.length >= _maxTermCacheEntries) {
    _termCache.remove(_termCache.keys.first);
  }
  final pattern = RegExp(
    r'(?<!\w)' + RegExp.escape(term),
    caseSensitive: false,
  );
  _termCache[term] = pattern;
  return pattern;
}

List<String> termsOf(String query) => query
    .toLowerCase()
    .split(RegExp(r'\s+'))
    .where((term) => term.isNotEmpty)
    .toList();

bool matchesTerms(String text, List<String> terms) {
  final haystack = text.toLowerCase();
  return terms.every((term) => termPattern(term).hasMatch(haystack));
}

/// Ranks cards with the documented 6/3/2/1 weights plus occurrence counts.
/// Preserves original order on equal scores (stable sort).
List<({ArticleCardEntity card, int score})> searchCards(
  Iterable<ArticleCardEntity> cards,
  String query,
) {
  final terms = termsOf(query);
  if (terms.isEmpty) {
    return cards.map((card) => (card: card, score: 0)).toList();
  }

  final indexed = <({ArticleCardEntity card, int score, int index})>[];
  var pos = 0;
  for (final card in cards) {
    final currentIndex = pos++;
    final blob = card.searchBlob;
    if (!terms.every((term) => termPattern(term).hasMatch(blob))) continue;

    var score = 0;
    final title = card.title.toLowerCase();
    final creator = card.creator.toLowerCase();
    final collection = card.collection.toLowerCase();
    final excerpt = card.excerpt.toLowerCase();

    for (final term in terms) {
      final pattern = termPattern(term);
      if (pattern.hasMatch(title)) score += 6;
      if (pattern.hasMatch(creator)) score += 3;
      if (pattern.hasMatch(collection)) score += 2;
      if (pattern.hasMatch(excerpt)) score += 1;
      score += pattern.allMatches(blob).length;
    }
    indexed.add((card: card, score: score, index: currentIndex));
  }
  indexed.sort((a, b) {
    final byScore = b.score.compareTo(a.score);
    if (byScore != 0) return byScore;
    return a.index.compareTo(b.index);
  });
  return indexed.map((entry) => (card: entry.card, score: entry.score)).toList();
}

SearchMatchKind matchKindOf(ArticleCardEntity card, String query) {
  final terms = termsOf(query);
  if (terms.isEmpty) return SearchMatchKind.title;
  final title = card.title.toLowerCase();
  if (terms.every((term) => termPattern(term).hasMatch(title))) {
    return SearchMatchKind.title;
  }
  if (terms.every(
    (term) => termPattern(term).hasMatch(card.creator.toLowerCase()),
  )) {
    return SearchMatchKind.creator;
  }
  if (terms.every(
    (term) => termPattern(term).hasMatch(card.collection.toLowerCase()),
  )) {
    return SearchMatchKind.collection;
  }
  if (terms.every(
    (term) => termPattern(term).hasMatch(card.excerpt.toLowerCase()),
  )) {
    return SearchMatchKind.excerpt;
  }
  return SearchMatchKind.body;
}

int bodyScore(String body, List<String> terms) {
  var hits = 0;
  final lower = body.toLowerCase();
  for (final term in terms) {
    hits += termPattern(term).allMatches(lower).length;
  }
  return hits;
}

int titleBonus(String title, List<String> terms) {
  final lower = title.toLowerCase();
  return terms.where((term) => termPattern(term).hasMatch(lower)).length * 3;
}

String snippetFor(String body, List<String> terms, {int limit = 160}) {
  final plain = body.replaceAll(RegExp(r'\s+'), ' ').trim();
  if (plain.isEmpty || terms.isEmpty) {
    return plain.substring(0, plain.length.clamp(0, limit));
  }
  final lower = plain.toLowerCase();
  var index = -1;
  for (final term in terms) {
    final match = termPattern(term).firstMatch(lower);
    if (match != null && (index == -1 || match.start < index)) {
      index = match.start;
    }
  }
  if (index == -1) return plain.substring(0, plain.length.clamp(0, limit));
  final start = (index - 40).clamp(0, plain.length);
  final end = (start + limit).clamp(0, plain.length);
  final prefix = start > 0 ? '…' : '';
  final suffix = end < plain.length ? '…' : '';
  return '$prefix${plain.substring(start, end).trim()}$suffix';
}
