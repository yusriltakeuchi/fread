import 'package:flutter_test/flutter_test.dart';
import 'package:fread/core/parsing/devalue_parser.dart';
import 'package:fread/core/parsing/markdown_image_splicer.dart';
import 'package:fread/core/parsing/svelte_payload.dart';

void main() {
  group('devalue parser', () {
    test('parses bare identifiers, void 0 and escapes', () {
      final value =
          DevalueParser(
                '{slug:"x",readingTime:7,flag:true,none:void 0,'
                'title:"A \\"quoted\\" \\u2014 title"}',
              ).parse()
              as Map;
      expect(value['slug'], 'x');
      expect(value['readingTime'], 7);
      expect(value['flag'], true);
      expect(value['none'], isNull);
      expect(value['title'], 'A "quoted" — title');
    });

    test('extracts streamed feed payloads', () {
      const html =
          '<script>__sveltekit_1.resolve(2, () => ['
          '{items:[{slug:"a",title:"A"}],randomItems:[]}'
          ']);</script>';
      final payload = extractStreamedPayload(html) as List;
      expect(payload, hasLength(1));
      expect((payload.first as Map)['items'], hasLength(1));
    });

    test('falls back to the items array', () {
      const html = 'foo items: [{slug:"a",title:"A"}] bar';
      final cards = extractCardArrays(html);
      expect(cards, hasLength(1));
    });
  });

  group('markdown image splicer', () {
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

    test('collects unplaceable images under Images', () {
      final result = markdownWithImages(
        markdown: 'Only text.',
        images: const [
          (url: 'u', alt: 'a', caption: '', anchor: 'never appears'),
        ],
      );
      expect(result, contains('### Images'));
    });
  });
}
