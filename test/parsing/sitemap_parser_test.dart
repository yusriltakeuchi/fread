import 'package:flutter_test/flutter_test.dart';
import 'package:fread/core/parsing/sitemap_parser.dart';

void main() {
  group('SitemapParser.index', () {
    test('keeps post sitemaps and parses their day', () {
      const xml = '''
<?xml version="1.0" encoding="UTF-8"?>
<sitemapindex xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
<sitemap><loc>https://medium.com/sitemap/posts/2026/posts-2026-12-10.xml</loc></sitemap>
<sitemap><loc>https://medium.com/sitemap/posts/2026/posts-2026-12-09.xml</loc></sitemap>
<sitemap><loc>https://medium.com/sitemap/catalogs/2026/catalogs-2026-04-13.xml</loc></sitemap>
</sitemapindex>
''';
      final entries = SitemapParser.index(xml);
      expect(entries.length, 2);
      expect(entries.first.day, DateTime.utc(2026, 12, 9));
      expect(entries.last.day, DateTime.utc(2026, 12, 10));
      expect(entries.last.filename, 'posts-2026-12-10.xml');
    });

    test('returns an empty list when no post sitemap is present', () {
      const xml = '<sitemapindex><sitemap><loc>'
          'https://medium.com/sitemap/catalogs/x.xml</loc></sitemap>'
          '</sitemapindex>';
      expect(SitemapParser.index(xml), isEmpty);
    });
  });

  group('SitemapParser.day', () {
    test('extracts every loc and ignores surrounding whitespace', () {
      const xml = '''
<urlset>
  <url><loc> https://medium.com/@writer/a-post-abc123 </loc></url>
  <url><loc>https://medium.com/@writer/second-def456</loc></url>
</urlset>
''';
      expect(SitemapParser.day(xml), [
        'https://medium.com/@writer/a-post-abc123',
        'https://medium.com/@writer/second-def456',
      ]);
    });

    test('returns an empty list for an unreadable page', () {
      expect(SitemapParser.day('<html><body>blocked</body></html>'), isEmpty);
    });
  });
}