import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/domain/entities/article/article_entities.dart';

final RegExp _imgTag = RegExp(r'<img\b([^>]*)>', caseSensitive: false);
final RegExp _imgAttr = RegExp(r'''([\w:-]+)\s*=\s*(?:"([^"]*)"|'([^']*)')''');
final RegExp _figcaption = RegExp(
  r'<figcaption[^>]*>(.*?)</figcaption>',
  caseSensitive: false,
  dotAll: true,
);
final RegExp _tags = RegExp(r'<[^>]+>');

/// Extracts inline images and the text that precedes each one.
List<ArticleImageEntity> extractArticleImages(
  String bodyHtml, {
  String baseUrl = Endpoint.mirrorBase,
}) {
  if (bodyHtml.isEmpty) return const [];

  final images = <ArticleImageEntity>[];
  final seen = <String>{};
  var lastAnchor = '';
  var position = 0;

  for (final match in _imgTag.allMatches(bodyHtml)) {
    final attrs = <String, String>{};
    for (final attr in _imgAttr.allMatches(match.group(1)!)) {
      final value = attr.group(2) ?? attr.group(3) ?? '';
      attrs[attr.group(1)!.toLowerCase()] = value;
    }

    final source = attrs['src'] ?? attrs['data-src'] ?? '';
    if (source.isEmpty || source.startsWith('data:')) continue;

    final className = (attrs['class'] ?? '').toLowerCase();
    final width = int.tryParse(attrs['width'] ?? '');
    final height = int.tryParse(attrs['height'] ?? '');
    if (className.contains('rounded-full') || className.contains('avatar')) {
      continue;
    }
    if (width != null && height != null && width <= 96 && height <= 96) {
      continue;
    }

    final fullSource = attrs['data-zoom-src'] ?? source;
    final url = absoluteUrl(baseUrl, source) ?? source;
    if (!seen.add(url)) continue;

    var alt = cleanText(attrs['alt']);
    if (const {'none', 'null', 'image'}.contains(alt.toLowerCase())) alt = '';

    final tail = bodyHtml.substring(match.end);
    final figureEnd = tail.toLowerCase().indexOf('</figure>');
    final window = figureEnd != -1
        ? tail.substring(0, figureEnd)
        : tail.substring(0, tail.length < 1500 ? tail.length : 1500);
    final captionMatch = _figcaption.firstMatch(window);
    final caption = captionMatch == null
        ? ''
        : cleanText(captionMatch.group(1));

    final chunk = _plainFragment(bodyHtml.substring(position, match.start));
    if (chunk.isNotEmpty) {
      lastAnchor = chunk.length > 180
          ? chunk.substring(chunk.length - 180)
          : chunk;
    }

    images.add(
      ArticleImageEntity(
        url: url,
        fullUrl: absoluteUrl(baseUrl, fullSource) ?? url,
        alt: alt,
        caption: caption,
        anchor: lastAnchor,
      ),
    );
    position = match.end;
  }
  return images;
}

String _plainFragment(String fragment) =>
    cleanText(fragment.replaceAll(_tags, ' '));
