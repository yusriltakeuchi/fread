import 'package:flutter_test/flutter_test.dart';
import 'package:fread/domain/entities/article/article_entities.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/feed/feed_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';

ArticleCardEntity _card(
  String slug, {
  int readingTime = 5,
  DateTime? publishedAt,
  String cardType = 'standard',
}) => ArticleCardEntity(
  slug: slug,
  title: 'Title $slug',
  url: 'https://freedium-mirror.cfd/$slug',
  readingTime: readingTime,
  publishedAt: publishedAt,
  cardType: cardType,
);

void main() {
  group('App enums', () {
    test('expose the documented variants', () {
      expect(ArticleSource.values, contains(ArticleSource.corpus));
      expect(FeedFilter.values.length, 4);
      expect(ReaderThemeMode.values.length, 5);
      expect(SearchMode.values.length, 3);
      expect(MirrorStatus.values.length, 4);
      expect(MirrorKind.values.length, 2);
      expect(LibraryTab.values.length, 3);
    });
  });

  group('ArticleEntity', () {
    final article = ArticleEntity(
      slug: 'a-post',
      title: 'A post',
      authors: const ['Ada', 'Grace'],
      html: '<p>Body</p>',
      tableOfContents: const [
        TocEntryEntity(id: 'intro', label: 'Intro'),
        TocEntryEntity(id: 'end', label: 'End', level: 2),
      ],
      images: const [
        ArticleImageEntity(url: 'a.jpg', fullUrl: 'https://x/a.jpg'),
      ],
      freediumUrl: 'https://freedium-mirror.cfd/a-post',
      fetchedAt: DateTime.utc(2026),
    );

    test('builds an author label', () {
      expect(article.authorLabel, 'Ada, Grace');
      expect(article.copyWith(authors: const []).authorLabel, 'Unknown author');
    });

    test('detects body, toc and image presence', () {
      expect(article.hasBody, isTrue);
      expect(article.hasToc, isTrue);
      expect(article.imageCount, 1);
      expect(article.copyWith(html: '  ', markdown: '').hasBody, isFalse);
    });
  });

  group('ArticleCardEntity', () {
    test('formats reading time', () {
      expect(_card('a', readingTime: 9).minutesLabel, '9 min');
      expect(_card('a', readingTime: 0).minutesLabel, '—');
    });

    test('requires a slug and title to be readable', () {
      expect(_card('a').isReadable, isTrue);
      expect(_card('').isReadable, isFalse);
      expect(_card('a').copyWith(title: ' ').isReadable, isFalse);
    });

    test('search blob is lowercase and includes metadata', () {
      final blob = _card('a').copyWith(creator: 'UX Magazine').searchBlob;
      expect(blob, contains('ux magazine'));
      expect(blob, isNot(contains('UX Magazine')));
    });
  });

  group('FeedSnapshotEntity', () {
    final now = DateTime.now().toUtc();
    final snapshot = FeedSnapshotEntity(
      items: [
        _card('latest', publishedAt: now.subtract(const Duration(days: 1))),
        _card(
          'old',
          publishedAt: now.subtract(const Duration(days: 30)),
          readingTime: 20,
        ),
        _card('long', readingTime: 15),
        _card('quote', cardType: 'quote'),
      ],
      randomItems: [_card('random')],
      fetchedAt: now,
    );

    test('latest dedupes and drops quote cards', () {
      final cards = snapshot.cardsFor(FeedFilter.latest);
      expect(cards.map((card) => card.slug), isNot(contains('quote')));
      expect(
        cards.map((card) => card.slug),
        containsAll(['latest', 'old', 'long']),
      );
    });

    test('trending prefers random items', () {
      final cards = snapshot.cardsFor(FeedFilter.trending);
      expect(cards.map((card) => card.slug), ['random']);
    });

    test('week keeps only recent items', () {
      final cards = snapshot.cardsFor(FeedFilter.week);
      expect(cards.map((card) => card.slug), ['latest']);
    });

    test('long keeps items with 12+ minutes', () {
      final cards = snapshot.cardsFor(FeedFilter.long);
      expect(cards.map((card) => card.slug), containsAll(['old', 'long']));
      expect(cards.map((card) => card.slug), isNot(contains('latest')));
    });

    test('dedupeCards drops empty slugs and duplicates', () {
      final cards = dedupeCards([
        _card('a'),
        _card('a'),
        _card(''),
        _card('stat', cardType: 'stat'),
        _card('b'),
      ]);
      expect(cards.map((card) => card.slug), ['a', 'b']);
    });
  });
}
