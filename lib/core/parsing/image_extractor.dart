import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/domain/entities/article/article_entities.dart';

final RegExp _imgTag = RegExp(r'<img\b([^>]*)>', caseSensitive: false);
final RegExp _imgAttr = RegExp(
  r'''([\w:-]+)\s*=\s*(?:"([^"]*)"|'([^']*)'|([^\s"'=<>`]+))''',
);
final RegExp _figcaption = RegExp(
  r'<figcaption[^>]*>(.*?)</figcaption>',
  caseSensitive: false,
  dotAll: true,
);
final RegExp _tags = RegExp(r'<[^>]+>');
final RegExp _numericPrefix = RegExp(r'^\s*(\d+(?:\.\d+)?)');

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
    final rawAttrs = match.group(1) ?? '';
    final attrs = <String, String>{};
    for (final attr in _imgAttr.allMatches(rawAttrs)) {
      final name = (attr.group(1) ?? '').toLowerCase();
      if (name.isEmpty) continue;
      final value = attr.group(2) ?? attr.group(3) ?? attr.group(4) ?? '';
      attrs[name] = value;
    }

    final source = (attrs['src'] ?? attrs['data-src'] ?? '').trim();
    if (source.isEmpty || source.toLowerCase().startsWith('data:')) continue;

    final className = (attrs['class'] ?? '').toLowerCase();
    final width = _parseIntAttr(attrs['width']);
    final height = _parseIntAttr(attrs['height']);
    if (className.contains('rounded-full') || className.contains('avatar')) {
      continue;
    }
    if (width != null && height != null && width <= 96 && height <= 96) {
      continue;
    }

    final fullSource = (attrs['data-zoom-src'] ?? source).trim();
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

int? _parseIntAttr(String? value) {
  if (value == null || value.isEmpty) return null;
  final match = _numericPrefix.firstMatch(value);
  if (match == null) return null;
  return double.tryParse(match.group(1) ?? '')?.round();
}

String _plainFragment(String fragment) =>
    cleanText(fragment.replaceAll(_tags, ' '));
