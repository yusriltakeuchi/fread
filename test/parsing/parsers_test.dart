import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fread/core/networks/exceptions.dart';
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
  group('UrlNormalizer (§13 vectors)', () {
    test('normalize accepts clean URLs and strips quotes', () {
      expect(
        UrlNormalizer.normalize("  'https://medium.com/@a/b'  "),
        'https://medium.com/@a/b',
      );
    });

    test('canonicalize removes tracking params and fragment', () {
      expect(
        UrlNormalizer.canonicalize(
          'https://medium.com/@a/b?utm_source=x&fbclid=y&id=2#top',
        ),
        'https://medium.com/@a/b?id=2',
      );
    });

    test('normalize adds https to bare host and supports host:port', () {
      expect(
        UrlNormalizer.normalize('medium.com/@a/b'),
        'https://medium.com/@a/b',
      );
      expect(
        UrlNormalizer.normalize('example.com:8080/post'),
        'https://example.com:8080/post',
      );
    });

    test('normalize extracts markdown links and prose share text', () {
      expect(
        UrlNormalizer.normalize('[title](https://medium.com/@a/b)'),
        'https://medium.com/@a/b',
      );
      expect(
        UrlNormalizer.normalize('Check this out: https://medium.com/@a/b.'),
        'https://medium.com/@a/b',
      );
    });

    test('rejects unsafe schemes, control chars, invalid ports, userinfo and >4096 chars', () {
      expect(UrlNormalizer.normalize('mailto:a@example.com'), isNull);
      expect(UrlNormalizer.normalize('javascript:alert(1)'), isNull);
      expect(UrlNormalizer.normalize('https://medium.com/@a/b<script>'), isNull);
      expect(UrlNormalizer.normalize('https://medium.com:99999/@a/b'), isNull);
      expect(UrlNormalizer.normalize('https://user:pass@medium.com/@a/b'), isNull);
      expect(
        UrlNormalizer.normalize('https://medium.com/${'a' * 4100}'),
        isNull,
      );
    });

    test('strips trailing dot from host and handles colon in path', () {
      expect(
        UrlNormalizer.normalize('https://medium.com./@a/b'),
        'https://medium.com/@a/b',
      );
      expect(
        UrlNormalizer.normalize('https://medium.com/@a/part:1'),
        'https://medium.com/@a/part:1',
      );
    });

    test('toMirror produces clean URL without trailing # fragment', () {
      final mirrored = UrlNormalizer.toMirror(
        'https://medium.com/@a/b#section-1',
        baseUrl: 'https://freedium-mirror.cfd',
      );
      expect(mirrored, 'https://freedium-mirror.cfd/https://medium.com/@a/b');
      expect(mirrored.endsWith('#'), isFalse);
    });

    test('isMediumOrMirrorUrl distinguishes Medium and mirror hosts from external sites', () {
      expect(UrlNormalizer.isMediumOrMirrorUrl('https://medium.com/@a/b'), isTrue);
      expect(UrlNormalizer.isMediumOrMirrorUrl('https://pub.medium.com/x'), isTrue);
      expect(UrlNormalizer.isMediumOrMirrorUrl('https://freedium-mirror.cfd/x'), isTrue);
      expect(UrlNormalizer.isMediumOrMirrorUrl('https://example.com/post'), isFalse);
    });

    test('isMediumArticleUrl identifies Medium articles vs non-article or external URLs', () {
      // Medium articles that should open inside ArticleScreen
      expect(
        UrlNormalizer.isMediumArticleUrl(
          'https://medium.com/@dev/canary-deployments-9f3c1e7a2b4d',
        ),
        isTrue,
      );
      expect(
        UrlNormalizer.isMediumArticleUrl(
          'https://medium.com/expedia-group-tech/istio-canary-9f3c1e7a2b4d',
        ),
        isTrue,
      );
      expect(
        UrlNormalizer.isMediumArticleUrl('https://medium.com/p/9f3c1e7a2b4d'),
        isTrue,
      );
      expect(
        UrlNormalizer.isMediumArticleUrl(
          'https://engineering.medium.com/deep-dive-9f3c1e7a2b4d',
        ),
        isTrue,
      );
      expect(
        UrlNormalizer.isMediumArticleUrl(
          'https://freedium-mirror.cfd/https://medium.com/@dev/rust-async-9f3c1e7a2b4d',
        ),
        isTrue,
      );
      expect(
        UrlNormalizer.isMediumArticleUrl(
          'https://betterprogramming.pub/clean-architecture-9f3c1e7a2b4d',
        ),
        isTrue,
      );

      // Non-article Medium pages & external URLs that should open in InAppBrowserScreen
      expect(
        UrlNormalizer.isMediumArticleUrl('https://medium.com/@dev'),
        isFalse,
      );
      expect(
        UrlNormalizer.isMediumArticleUrl('https://medium.com/expedia-group-tech'),
        isFalse,
      );
      expect(
        UrlNormalizer.isMediumArticleUrl('https://medium.com/tag/kubernetes'),
        isFalse,
      );
      expect(
        UrlNormalizer.isMediumArticleUrl('https://link.medium.com/abc123XYZ'),
        isFalse,
      );
      expect(
        UrlNormalizer.isMediumArticleUrl(
          'https://github.com/fluxcd/flagger/commit/9f3c1e7a2b4d',
        ),
        isFalse,
      );
      expect(
        UrlNormalizer.isMediumArticleUrl(
          'http://localhost:3000/d/flagger-istio/istio-canary',
        ),
        isFalse,
      );
      expect(
        UrlNormalizer.isMediumArticleUrl('https://kubernetes.io/docs/concepts/'),
        isFalse,
      );
    });

    test('extractArticleTarget unwraps mirror prefixes and strips tracking params', () {
      expect(
        UrlNormalizer.extractArticleTarget(
          'https://freedium-mirror.cfd/https://medium.com/@dev/rust-async-9f3c1e7a2b4d?source=rss',
        ),
        'https://medium.com/@dev/rust-async-9f3c1e7a2b4d',
      );
      expect(
        UrlNormalizer.extractArticleTarget(
          'https://freedium-mirror.cfd/@dev/rust-async-9f3c1e7a2b4d',
        ),
        'https://medium.com/@dev/rust-async-9f3c1e7a2b4d',
      );
      expect(
        UrlNormalizer.extractArticleTarget(
          'https://betterprogramming.pub/clean-architecture-9f3c1e7a2b4d?utm_source=test',
        ),
        'https://betterprogramming.pub/clean-architecture-9f3c1e7a2b4d',
      );
    });

    test('normalizeTarget keeps slugs and paths and rejects unsafe schemes or non-Medium when required', () {
      expect(
        UrlNormalizer.normalizeTarget('fludev/post-37b73ebd4430'),
        'fludev/post-37b73ebd4430',
      );
      expect(UrlNormalizer.normalizeTarget('abcd'), 'abcd');
      expect(
        UrlNormalizer.normalizeTarget('https://freedium-mirror.cfd/fludev/post-1'),
        'fludev/post-1',
      );
      expect(
        () => UrlNormalizer.normalizeTarget('mailto:test@example.com'),
        throwsA(isA<InvalidTargetException>()),
      );
      expect(
        () => UrlNormalizer.normalizeTarget(
          'https://example.com/not-medium',
          requireMediumHost: true,
        ),
        throwsA(isA<InvalidTargetException>()),
      );
    });
  });

  group('FeedParser', () {
    late String html;

    setUpAll(() {
      html = File('test/fixtures/home.html').readAsStringSync();
    });

    test('parses cards and unlocked count from fixture', () {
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

    test('drops quote/stat cards and empty slugs; fills untitled and resolves relative images', () {
      expect(
        FeedParser.cardFromFeed({'slug': 'x', 'title': 'x', 'cardType': 'quote'}),
        isNull,
      );
      expect(
        FeedParser.cardFromFeed({'slug': 'x', 'title': 'x', 'cardType': 'stat'}),
        isNull,
      );
      expect(FeedParser.cardFromFeed({'slug': '', 'title': 'x'}), isNull);

      final untitled = FeedParser.cardFromFeed({
        'slug': 'pub/post',
        'title': '',
        'imageUrl': '/x.jpg',
      });
      expect(untitled, isNotNull);
      expect(untitled!.title, '(untitled)');
      expect(untitled.imageUrl, 'https://freedium-mirror.cfd/x.jpg');

      final protoRel = FeedParser.cardFromFeed({
        'slug': 'pub/post-2',
        'title': 'Proto',
        'imageUrl': '//cdn.example.com/y.jpg',
      });
      expect(protoRel!.imageUrl, 'https://cdn.example.com/y.jpg');
    });

    test('handles isFeedEmpty=true and backendError, and throws ParseException on blank HTML', () {
      const emptyHtml =
          '<script>__sveltekit_1.resolve(2, () => [{items:[],isFeedEmpty:true,backendError:"maintenance"}]);</script>';
      final snap = FeedParser.parse(emptyHtml);
      expect(snap.isEmpty, isTrue);
      expect(snap.backendError, 'maintenance');
      expect(snap.items, isEmpty);

      expect(
        () => FeedParser.parse('<html><body>no payload</body></html>'),
        throwsA(isA<ParseException>()),
      );
    });
  });

  group('RssParser', () {
    test('parses rss.xml fixture with dc:creator, author fallback and RFC-822 dates', () {
      final xml = File('test/fixtures/rss.xml').readAsStringSync();
      final cards = RssParser.parse(xml, baseUrl: 'https://freedium-mirror.cfd/');
      expect(cards, hasLength(2));
      expect(cards[0].title, 'Building Reliable Flutter Apps & Offline Caches');
      expect(cards[0].slug, 'flutter-dev/building-reliable-flutter-apps-1a2b3c4d5e6f');
      expect(cards[0].creator, 'Nadia Pratama');
      expect(cards[0].publishedAt, DateTime.utc(2026, 12, 8, 9, 30));
      expect(cards[0].source, ArticleSource.rss);

      expect(cards[0].originalUrl, 'flutter-dev/building-reliable-flutter-apps-1a2b3c4d5e6f');
      expect(cards[1].title, 'Zero-Copy Parsers in Dart 3');
      expect(cards[1].creator, 'Raka Wijaya');
      expect(cards[1].url, 'https://medium.com/@raka/zero-copy-parsers-in-dart-3-abcdef123456');
      expect(cards[1].publishedAt, DateTime.utc(2026, 12, 7, 8, 45));
    });
  });

  group('ArticleParser', () {
    late String html;

    setUpAll(() {
      html = File('test/fixtures/article.html').readAsStringSync();
    });

    test('extracts markdown, html, authors, toc and images from fixture', () {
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

    test('throws ArticleNotFoundException when eager.error is present', () {
      const errorHtml =
          '<script>kit.start(app, element, {data:[{type:"data",data:{eager:{error:{status:404,message:"Not found"}}}}]});</script>';
      expect(
        () => ArticleParser.parse(errorHtml, path: 'missing-post'),
        throwsA(isA<ArticleNotFoundException>().having((e) => e.status, 'status', 404)),
      );
    });

    test('falls back to HTML h2/h3 headings for TOC when payload toc is empty', () {
      const fallbackHtml = '''
      <script>
        article: {title:"Fallback Title",authors:["Ana"]},
        markdown: "Hello world",
        html: "<h2 id=\\"intro\\">Introduction</h2><p>Body</p><h3 id=\\"deep\\">Deep Dive</h3>"
      </script>
      ''';
      final article = ArticleParser.parse(fallbackHtml, path: 'ana/fallback');
      expect(article.title, 'Fallback Title');
      expect(article.tableOfContents, hasLength(2));
      expect(article.tableOfContents.first.id, 'intro');
      expect(article.tableOfContents.first.level, 2);
      expect(article.tableOfContents.last.id, 'deep');
      expect(article.tableOfContents.last.level, 3);
    });

    test('throws ParseException for an HTML page without a payload', () {
      expect(
        () => ArticleParser.parse('<html><body>nope</body></html>', path: 'x'),
        throwsA(isA<ParseException>()),
      );
    });
  });

  group('ImageExtractor (fixture)', () {
    test('parses image_body.html: prefers data-zoom-src, keeps captions, skips avatars/tiny/data/dupes', () {
      final body = File('test/fixtures/image_body.html').readAsStringSync();
      final images = extractArticleImages(body);
      expect(images, hasLength(3));
      expect(images[0].url, 'https://freedium-mirror.cfd/cdn/diagram-thumb.jpg');
      expect(images[0].fullUrl, 'https://miro.medium.com/v2/resize:fit:1400/diagram.jpg');
      expect(images[0].caption, 'Figure 1: Three-tier offline cache pipeline.');
      expect(images[0].anchor, contains('Opening paragraph'));

      expect(images[1].url, 'https://miro.medium.com/v2/inline-photo.png');
      expect(images[1].alt, isEmpty); // alt="none" stripped

      expect(images[2].url, 'https://cdn.example.com/chart.webp');
      expect(images[2].alt, isEmpty); // alt="image" stripped
      expect(images[2].caption, 'Latency percentiles across mirrors.');
    });
  });

  group('TextUtils', () {
    test('cleanText unescapes entities and strips HTML tags', () {
      expect(cleanText('&lt;b&gt;Hello &amp; world&lt;/b&gt;'), 'Hello & world');
    });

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

    test('slugifyFileName never appends ellipsis', () {
      final name = slugifyFileName('Very Long Title ' * 10);
      expect(name, isNot(contains('…')));
      expect(name.length, lessThanOrEqualTo(60));
    });

    test('parseRfc822Date handles GMT, numeric offsets and named zones', () {
      expect(
        parseRfc822Date('Mon, 08 Dec 2026 12:00:00 EST'),
        DateTime.utc(2026, 12, 8, 17),
      );
      expect(parseRfc822Date('Mon, 31 Feb 2026 12:00:00 GMT'), isNull);
    });

    test('formatCount', () {
      expect(formatCount(41207), '41k');
      expect(formatCount(1200000), '1.2M');
      expect(formatCount(null), '—');
    });
  });

  group('SearchRanker (§13 scoring vectors)', () {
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
      ArticleCardEntity(
        slug: 'excerpt-only',
        title: 'Systems guide',
        url: 'u3',
        excerpt: 'rust programming',
      ),
    ];

    test('matches word starts, not substrings', () {
      final results = searchCards(cards, 'rust');
      expect(results.map((e) => e.card.slug), ['rust-1', 'excerpt-only']);
    });

    test('scores title (6) > excerpt (2) + occurrences', () {
      final results = searchCards(cards, 'rust');
      expect(results.first.card.slug, 'rust-1');
      expect(results.first.score, greaterThan(results.last.score));
    });

    test('preserves stable order on equal scores', () {
      const tied = [
        ArticleCardEntity(slug: 'first', title: 'Dart tips', url: 'u1'),
        ArticleCardEntity(slug: 'second', title: 'Dart tips', url: 'u2'),
      ];
      final results = searchCards(tied, 'dart');
      expect(results.map((r) => r.card.slug), ['first', 'second']);
    });

    test('matchesTerms requires every token', () {
      expect(matchesTerms('rust async runtime', ['rust', 'async']), isTrue);
      expect(matchesTerms('rust runtime', ['rust', 'async']), isFalse);
    });
  });
}
