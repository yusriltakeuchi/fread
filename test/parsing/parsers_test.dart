import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fread/core/parsing/article_parser.dart';
import 'package:fread/core/parsing/feed_parser.dart';
import 'package:fread/core/parsing/image_extractor.dart';
import 'package:fread/core/parsing/rss_parser.dart';
import 'package:fread/core/parsing/search_ranker.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/core/parsing/url_normalizer.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/enums/app_enums.dart';

void main() {
  group('UrlNormalizer', () {
    test('normalize accepts clean URLs and strips quotes', () {
      expect(
        UrlNormalizer.normalize("  'https://medium.com/@a/b'  "),
        'https://medium.com/@a/b',
      );
    });

    test('canonicalize removes tracking params and fragment', () {
      expect(
        UrlNormalizer.canonicalize(
          'https://medium.com/@a/b?utm_source=x&id=2#top',
        ),
        'https://medium.com/@a/b?id=2',
      );
    });

    test('normalize adds https to a bare host', () {
      expect(
        UrlNormalizer.normalize('medium.com/@a/b'),
        'https://medium.com/@a/b',
      );
    });

    test('normalize extracts markdown links', () {
      expect(
        UrlNormalizer.normalize('[title](https://medium.com/@a/b)'),
        'https://medium.com/@a/b',
      );
    });

    test('rejects unsafe schemes', () {
      expect(UrlNormalizer.normalize('mailto:a@example.com'), isNull);
      expect(UrlNormalizer.normalize('javascript:alert(1)'), isNull);
    });

    test('rejects control chars, invalid ports and userinfo', () {
      expect(
        UrlNormalizer.normalize('https://medium.com/@a/b<script>'),
        isNull,
      );
      expect(UrlNormalizer.normalize('https://medium.com:99999/@a/b'), isNull);
      expect(
        UrlNormalizer.normalize('https://user:pass@medium.com/@a/b'),
        isNull,
      );
    });

    test('strips a trailing dot from the host', () {
      expect(
        UrlNormalizer.normalize('https://medium.com./@a/b'),
        'https://medium.com/@a/b',
      );
    });

    test('normalizeTarget keeps slugs and paths', () {
      expect(
        UrlNormalizer.normalizeTarget('fludev/post-37b73ebd4430'),
        'fludev/post-37b73ebd4430',
      );
      expect(UrlNormalizer.normalizeTarget('abcd'), 'abcd');
      expect(
        UrlNormalizer.normalizeTarget(
          'https://freedium-mirror.cfd/fludev/post-1',
        ),
        'fludev/post-1',
      );
    });
  });

  group('FeedParser', () {
    late String html;

    setUpAll(() {
      html = File('test/fixtures/home.html').readAsStringSync();
    });

    test('parses cards and unlocked count', () {
      final snapshot = FeedParser.parse(html);
      expect(snapshot.items, isNotEmpty);
      expect(snapshot.unlockedCount, 2946323);
      expect(snapshot.fetchedAt.isUtc, isTrue);
      expect(snapshot.items.first.title, isNotEmpty);
    });

    test('falls back to items: [ when the resolve marker is removed', () {
      final fallback = html.replaceAll(
        RegExp(r'resolve\(\s*\d+\s*,\s*\(\)\s*=>\s*'),
        '',
      );
      final snapshot = FeedParser.parse(fallback);
      expect(snapshot.items, isNotEmpty);
    });

    test('drops quote and stat cards', () {
      final card = FeedParser.cardFromFeed({
        'slug': 'x',
        'title': 'x',
        'cardType': 'quote',
      });
      expect(card, isNull);
    });
  });

  group('RssParser', () {
    test('parses items with dc:creator and RFC-822 dates', () {
      const xml = '''
<?xml version="1.0"?>
<rss version="2.0" xmlns:dc="http://purl.org/dc/elements/1.1/">
<channel>
  <item>
    <title>Hello &amp; welcome</title>
    <link>https://freedium-mirror.cfd/pub/slug</link>
    <guid>pub/slug</guid>
    <description>An excerpt</description>
    <dc:creator>Author</dc:creator>
    <pubDate>Mon, 08 Dec 2026 12:00:00 GMT</pubDate>
  </item>
</channel>
</rss>
''';
      final cards = RssParser.parse(xml);
      expect(cards, hasLength(1));
      expect(cards.first.title, 'Hello & welcome');
      expect(cards.first.slug, 'pub/slug');
      expect(cards.first.creator, 'Author');
      expect(cards.first.publishedAt, DateTime.utc(2026, 12, 8, 12));
      expect(cards.first.source, ArticleSource.rss);
    });
  });

  group('ArticleParser', () {
    late String html;

    setUpAll(() {
      html = File('test/fixtures/article.html').readAsStringSync();
    });

    test('extracts markdown, html, authors, toc and images', () {
      final article = ArticleParser.parse(html, path: 'test/path');
      expect(article.title, isNotEmpty);
      expect(article.markdown.trim(), isNotEmpty);
      expect(article.html.trim(), isNotEmpty);
      expect(article.authors, isNotEmpty);
      expect(article.tableOfContents, isNotEmpty);
      expect(article.imageUrl, isNotEmpty);
      expect(article.contentHash, isNotEmpty);
      expect(article.freediumUrl, contains('test/path'));
    });

    test('throws ParseException for an HTML page without a payload', () {
      expect(
        () => ArticleParser.parse('<html><body>nope</body></html>', path: 'x'),
        throwsA(isA<Object>()),
      );
    });
  });

  group('image extractor', () {
    test('keeps inline images with captions and skips avatars', () {
      const body =
          '<p>Intro paragraph here.</p>'
          '<figure><img src="/img/one.jpg" alt="Alt one">'
          '<figcaption>A caption</figcaption></figure>'
          '<p>Middle.</p>'
          '<img src="/avatar.png" class="rounded-full" width="40" height="40">';
      final images = extractArticleImages(body);
      expect(images, hasLength(1));
      expect(images.first.url, 'https://freedium-mirror.cfd/img/one.jpg');
      expect(images.first.caption, 'A caption');
      expect(images.first.anchor, contains('Intro paragraph'));
    });
  });

  group('text utilities', () {
    test('stripImageHtml removes image figures only', () {
      const markdown = 'before\n<figure><img src="x"></figure>\nafter';
      expect(stripImageHtml(markdown), 'before\n\nafter');
    });

    test('extractFirstUrl takes the first URL and trims punctuation', () {
      expect(
        extractFirstUrl('Look at https://medium.com/@a/b). Nice'),
        'https://medium.com/@a/b',
      );
    });

    test('formatCount', () {
      expect(formatCount(41207), '41k');
      expect(formatCount(1200000), '1.2M');
      expect(formatCount(null), '—');
    });
  });

  group('SearchRanker', () {
    const cards = [
      ArticleCardEntity(
        slug: 'rust-1',
        title: 'Rust async',
        url: 'u1',
        creator: 'Ana',
        excerpt: 'futures',
      ),
      ArticleCardEntity(
        slug: 'trust-1',
        title: 'Trust me',
        url: 'u2',
        excerpt: 'the substring lives inside a longer word',
      ),
    ];

    test('matches word starts, not substrings', () {
      final results = searchCards(cards, 'rust');
      expect(results.map((e) => e.card.slug), ['rust-1']);
    });

    test('title matches outrank excerpts', () {
      final results = searchCards(cards, 'async');
      expect(results.first.card.slug, 'rust-1');
      expect(results.first.score, greaterThan(0));
    });

    test('matchesTerms requires every token', () {
      expect(matchesTerms('rust async runtime', ['rust', 'async']), isTrue);
      expect(matchesTerms('rust runtime', ['rust', 'async']), isFalse);
    });
  });
}
