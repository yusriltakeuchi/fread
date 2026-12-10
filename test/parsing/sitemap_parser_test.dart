import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fread/core/parsing/sitemap_parser.dart';
import 'package:fread/core/parsing/slug_utils.dart';

void main() {
  group('SitemapParser.index', () {
    test('keeps post sitemaps from fixture, parses both URL styles, skips invalid dates', () {
      final xml = File('test/fixtures/sitemap_index.xml').readAsStringSync();
      final entries = SitemapParser.index(xml);
      expect(entries.length, 4);
      expect(entries[0].day, DateTime.utc(2025, 6, 15));
      expect(entries[1].day, DateTime.utc(2026, 12, 8));
      expect(entries[2].day, DateTime.utc(2026, 12, 9));
      expect(entries[3].day, DateTime.utc(2026, 12, 10));
      expect(entries[3].filename, 'medium-2026-12-10.xml');
      expect(entries[1].filename, 'medium-2026-12-08.xml');
    });

    test('returns an empty list when no post sitemap is present', () {
      const xml = '<sitemapindex><sitemap><loc>'
          'https://medium.com/sitemap/catalogs/x.xml</loc></sitemap>'
          '</sitemapindex>';
      expect(SitemapParser.index(xml), isEmpty);
    });
  });

  group('SitemapParser.day', () {
    test('extracts every loc from fixture and ignores surrounding whitespace', () {
      final xml = File('test/fixtures/sitemap_day.xml').readAsStringSync();
      final urls = SitemapParser.day(xml);
      expect(urls, hasLength(4));
      expect(urls.first, 'https://medium.com/@dev/flutter-clean-architecture-guide-1a2b3c4d5e6f');
      expect(urls.last, 'https://medium.com/@writer/caf%C3%A9-typography-notes-123456');
    });

    test('returns an empty list for an unreadable page', () {
      expect(SitemapParser.day('<html><body>blocked</body></html>'), isEmpty);
    });
  });

  group('SlugUtils', () {
    test('titleFromSlug strips 6+ hex hash and Title Cases every word', () {
      expect(
        titleFromSlug('https://medium.com/@dev/flutter-clean-architecture-1a2b3c4d5e6f'),
        'Flutter Clean Architecture',
      );
      expect(
        titleFromSlug('https://medium.com/@dev/rust-async-abcdef'),
        'Rust Async',
      );
    });

    test('titleFromSlug handles percent-encoding and malformed escapes safely', () {
      expect(
        titleFromSlug('https://medium.com/@writer/caf%C3%A9-typography-123456'),
        'Café Typography',
      );
      expect(
        titleFromSlug('https://medium.com/@writer/100%-pure-dart-abcdef'),
        '100% Pure Dart',
      );
    });

    test('slugText flattens path segments and separators to lowercase words', () {
      expect(
        slugText('https://medium.com/@dev/rust-async_runtime-1a2b3c4d5e6f'),
        '@dev rust async runtime 1a2b3c4d5e6f',
      );
    });

    test('dayFromSitemapUrl supports filename and path formats and rejects invalid calendar dates', () {
      expect(
        dayFromSitemapUrl('https://medium.com/sitemap/posts/2026/posts-2026-12-10.xml'),
        DateTime.utc(2026, 12, 10),
      );
      expect(
        dayFromSitemapUrl('https://medium.com/sitemap/posts/2026/12/08.xml'),
        DateTime.utc(2026, 12, 8),
      );
      expect(
        dayFromSitemapUrl('https://medium.com/sitemap/posts/2026/posts-2026-02-31.xml'),
        isNull,
      );
    });
  });
}
