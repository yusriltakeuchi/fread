import 'package:flutter_test/flutter_test.dart';
import 'package:fread/core/parsing/devalue_parser.dart';
import 'package:fread/core/parsing/markdown_image_splicer.dart';
import 'package:fread/core/parsing/markdown_utils.dart';
import 'package:fread/core/parsing/svelte_payload.dart';
import 'package:fread/domain/entities/article/article_entities.dart';

void main() {
  group('DevalueParser (§2.5 vectors)', () {
    test('parses bare identifiers, void 0, undefined, NaN, Infinity and escapes', () {
      final value =
          DevalueParser(
                '{slug:"x",readingTime:7,flag:true,none:void 0,undef:undefined,'
                'nan:NaN,inf:Infinity,negInf:-Infinity,'
                'title:"A \\"quoted\\" \\u2014 \\x41 title"}',
              ).parse()
              as Map;
      expect(value['slug'], 'x');
      expect(value['readingTime'], 7);
      expect(value['flag'], true);
      expect(value['none'], isNull);
      expect(value['undef'], isNull);
      expect(value['nan'], isNull);
      expect(value['inf'], isNull);
      expect(value['negInf'], isNull);
      expect(value['title'], 'A "quoted" — A title');
    });

    test('parses surrogate pairs, floats, exponents, trailing commas and line continuations', () {
      final value =
          DevalueParser(
                '{emoji:"\\uD83D\\uDE00",pi:3.1415,exp:1.5e2,neg:-42,'
                'list:[1,2,3,],wrapped:"hello \\\r\nworld",}',
              ).parse()
              as Map;
      expect(value['emoji'], '😀');
      expect(value['pi'], closeTo(3.1415, 0.0001));
      expect(value['exp'], closeTo(150, 0.001));
      expect(value['neg'], -42);
      expect(value['list'], [1, 2, 3]);
      expect(value['wrapped'], 'hello world');
    });

    test('falls back to double on huge integer overflow', () {
      final value =
          DevalueParser('{big:99999999999999999999999999999}').parse() as Map;
      expect(value['big'], isA<double>());
    });

    test('throws DevalueException with position details on malformed input', () {
      expect(
        () => DevalueParser('{"a":}').parse(),
        throwsA(isA<DevalueException>().having((e) => e.message, 'message', contains('at'))),
      );
      expect(
        () => DevalueParser('"unterminated').parse(),
        throwsA(isA<DevalueException>()),
      );
      expect(
        () => DevalueParser(r'"\u12"').parse(),
        throwsA(isA<DevalueException>()),
      );
    });

    test('extracts streamed feed payloads and falls back to items array', () {
      const html =
          '<script>__sveltekit_1.resolve(2, () => ['
          '{items:[{slug:"a",title:"A"}],randomItems:[]}'
          ']);</script>';
      final payload = extractStreamedPayload(html) as List;
      expect(payload, hasLength(1));
      expect((payload.first as Map)['items'], hasLength(1));

      const fallbackHtml = 'foo items: [{slug:"a",title:"A"}] bar';
      final cards = extractCardArrays(fallbackHtml);
      expect(cards, hasLength(1));
    });
  });

  group('MarkdownImageSplicer', () {
    test('places images after their anchor text', () {
      const markdown = 'Alpha paragraph.\n\nBeta paragraph.';
      final result = markdownWithImages(
        markdown: markdown,
        images: const [
          (
            url: 'https://img/1.jpg',
            alt: 'one',
            caption: 'First',
            anchor: 'Alpha paragraph.',
          ),
        ],
      );
      expect(
        result.indexOf('Alpha paragraph.'),
        lessThan(result.indexOf('![First](https://img/1.jpg)')),
      );
      expect(
        result.indexOf('![First](https://img/1.jpg)'),
        lessThan(result.indexOf('Beta paragraph.')),
      );
    });

    test('places images with short anchors (< 15 chars) and applies urlMap', () {
      const markdown = 'Short intro.\n\nNext section.';
      final result = markdownWithImages(
        markdown: markdown,
        images: const [
          (
            url: 'https://img/short.jpg',
            alt: 'Short alt',
            caption: '',
            anchor: 'Short intro.',
          ),
        ],
        urlMap: const {'https://img/short.jpg': 'images/01.jpg'},
      );
      expect(result, contains('![Short alt](images/01.jpg)'));
      expect(result, isNot(contains('### Images')));
    });

    test('never splices inside a markdown link syntax', () {
      const markdown = 'See [Architecture Guide](https://example.com/guide) for details.\n\nAfter.';
      final result = markdownWithImages(
        markdown: markdown,
        images: const [
          (
            url: 'https://img/link.jpg',
            alt: 'Guide',
            caption: '',
            anchor: 'Architecture Guide',
          ),
        ],
      );
      expect(result, contains('[Architecture Guide](https://example.com/guide)'));
      expect(result, contains('![Guide](https://img/link.jpg)'));
      expect(
        result.indexOf('(https://example.com/guide)'),
        lessThan(result.indexOf('![Guide](https://img/link.jpg)')),
      );
    });

    test('handles duplicate anchors and collects unplaceable images under Images', () {
      const markdown = 'Repeated sentence here.\n\nRepeated sentence here.';
      final result = markdownWithImages(
        markdown: markdown,
        images: const [
          (url: 'u1', alt: 'a1', caption: '', anchor: 'Repeated sentence here.'),
          (url: 'u2', alt: 'a2', caption: '', anchor: 'Repeated sentence here.'),
          (url: 'u3', alt: 'a3', caption: '', anchor: 'never appears anywhere'),
        ],
      );
      expect(result, contains('![a1](u1)'));
      expect(result, contains('![a2](u2)'));
      expect(result, contains('### Images'));
      expect(result, contains('![a3](u3)'));
    });
  });

  group('formatArticleMarkdown', () {
    test('produces YAML frontmatter and splices images when requested', () {
      final article = ArticleEntity(
        slug: 'test-article',
        title: 'Clean "Architecture" Guide',
        subtitle: 'Building offline readers',
        authors: const ['Nadia', 'Raka'],
        publishedAt: DateTime.utc(2026, 12, 10),
        url: 'https://medium.com/@nadia/test-article',
        freediumUrl: 'https://freedium-mirror.cfd/test-article',
        fetchedAt: DateTime.utc(2026, 12, 10),
        markdown: 'First paragraph here.\n\nSecond paragraph.',
        images: const [
          ArticleImageEntity(
            url: 'https://img/1.jpg',
            fullUrl: 'https://img/1-full.jpg',
            alt: 'Diagram',
            caption: 'Diagram caption',
            anchor: 'First paragraph here.',
          ),
        ],
      );

      final withImgs = formatArticleMarkdown(
        article,
        includeImages: true,
        includeMetadata: true,
      );
      expect(withImgs, startsWith('---\n'));
      expect(withImgs, contains('title: "Clean \\"Architecture\\" Guide"'));
      expect(withImgs, contains('authors: ["Nadia", "Raka"]'));
      expect(withImgs, contains('original_url: "https://medium.com/@nadia/test-article"'));
      expect(withImgs, contains('![Diagram caption](https://img/1.jpg)'));

      final textOnly = formatArticleMarkdown(article, includeImages: false);
      expect(textOnly, isNot(contains('![Diagram caption]')));
      expect(textOnly, contains('First paragraph here.'));
    });
  });
}
