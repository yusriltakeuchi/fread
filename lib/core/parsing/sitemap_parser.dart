import 'package:fread/core/parsing/slug_utils.dart';
import 'package:fread/domain/entities/search/search_entities.dart';

final RegExp _locPattern = RegExp(r'<loc>\s*([^<\s]+)\s*</loc>');

abstract final class SitemapParser {
  /// Parses the Medium sitemap index. Only `/posts/` sitemaps are kept.
  static List<CorpusSitemapEntity> index(String xmlText) {
    final entries = <CorpusSitemapEntity>[];
    for (final match in _locPattern.allMatches(xmlText)) {
      final url = match.group(1)!;
      if (!url.contains('/posts/')) continue;
      final day = dayFromSitemapUrl(url);
      if (day == null) continue;
      entries.add(CorpusSitemapEntity(url: url, day: day));
    }
    entries.sort((a, b) => a.day.compareTo(b.day));
    return entries;
  }

  /// Parses one daily sitemap into article URLs.
  static List<String> day(String xmlText) {
    final urls = <String>[];
    for (final match in _locPattern.allMatches(xmlText)) {
      final url = match.group(1)!.trim();
      if (url.isNotEmpty) urls.add(url);
    }
    return urls;
  }
}
