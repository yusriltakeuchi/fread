import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/enums/app_enums.dart';

final Map<String, RegExp> _termCache = {};

RegExp termPattern(String term) => _termCache.putIfAbsent(
  term,
  () => RegExp(r'(?<!\w)' + RegExp.escape(term), caseSensitive: false),
);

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
List<({ArticleCardEntity card, int score})> searchCards(
  Iterable<ArticleCardEntity> cards,
  String query,
) {
  final terms = termsOf(query);
  if (terms.isEmpty) {
    return cards.map((card) => (card: card, score: 0)).toList();
  }

  final results = <({ArticleCardEntity card, int score})>[];
  for (final card in cards) {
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
    results.add((card: card, score: score));
  }
  results.sort((a, b) => b.score.compareTo(a.score));
  return results;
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
  for (final term in terms) {
    hits += termPattern(term).allMatches(body.toLowerCase()).length;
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
