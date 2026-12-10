import 'package:fread/core/parsing/text_utils.dart';

/// A case-folded view of Markdown with a map from kept characters back to
/// their offsets in the original string.
class NormalizedMarkdown {
  const NormalizedMarkdown(this.text, this.positions);
  final String text;
  final List<int> positions;
}

final RegExp _linkPattern = RegExp(r'!?\[([^\]]*)\]\([^)]*\)');

NormalizedMarkdown normalizeWithMap(String source) {
  final chars = <String>[];
  final positions = <int>[];
  var index = 0;

  void emit(String char, int offset) {
    if ('*_`#>'.contains(char)) return;
    if (char.trim().isEmpty) {
      if (chars.isEmpty || chars.last == ' ') return;
      chars.add(' ');
      positions.add(offset);
      return;
    }
    chars.add(char.toLowerCase());
    positions.add(offset);
  }

  while (index < source.length) {
    final match = _linkPattern.matchAsPrefix(source, index);
    if (match != null) {
      final label = match.group(1) ?? '';
      final base = source.indexOf(label, match.start);
      for (var i = 0; i < label.length; i++) {
        emit(label[i], base + i);
      }
      index = match.end;
      continue;
    }
    emit(source[index], index);
    index++;
  }

  while (chars.isNotEmpty && chars.first == ' ') {
    chars.removeAt(0);
    positions.removeAt(0);
  }
  return NormalizedMarkdown(chars.join(), positions);
}

String normalizeForMatch(String text) {
  final stripped = text.replaceAllMapped(_linkPattern, (m) => m.group(1) ?? '');
  final cleaned = stripped.replaceAll(RegExp(r'[*_`#>]'), '');
  return cleaned.replaceAll(RegExp(r'\s+'), ' ').trim().toLowerCase();
}

/// Splices `![alt](url)` markers back into the Markdown body using the
/// anchors captured from the article HTML.
String markdownWithImages({
  required String markdown,
  required List<({String url, String alt, String caption, String anchor})>
  images,
  Map<String, String> urlMap = const {},
}) {
  if (images.isEmpty) return stripImageHtml(markdown);

  final body = stripImageHtml(markdown);
  final normalized = normalizeWithMap(body);
  final pieces = <String>[];
  final unplaced = <String>[];
  var cursor = 0;
  var searchFrom = 0;

  for (final image in images) {
    final url = urlMap[image.url] ?? image.url;
    var alt = (image.caption.isNotEmpty ? image.caption : image.alt).trim();
    alt = alt.replaceAll('[', '(').replaceAll(']', ')').replaceAll('\n', ' ');
    final marker = '\n\n![$alt]($url)\n\n';

    final anchor = normalizeForMatch(image.anchor);
    if (anchor.isEmpty) {
      pieces.add(marker);
      continue;
    }

    var found = -1;
    var used = 0;
    for (final length in const [70, 50, 35, 25, 15]) {
      if (anchor.length < length) continue;
      final candidate = anchor.substring(anchor.length - length);
      found = normalized.text.indexOf(candidate, searchFrom);
      if (found == -1) found = normalized.text.lastIndexOf(candidate);
      if (found != -1) {
        used = length;
        break;
      }
    }
    if (found == -1) {
      unplaced.add(marker.trim());
      continue;
    }

    final rawIndex = (found + used - 1).clamp(
      0,
      normalized.positions.length - 1,
    );
    final end = normalized.positions[rawIndex] + 1;
    if (end <= cursor) {
      pieces.add(marker);
    } else {
      pieces.add(body.substring(cursor, end));
      pieces.add(marker);
      cursor = end;
    }
    searchFrom = searchFrom > found + used ? searchFrom : found + used;
  }

  pieces.add(body.substring(cursor));
  var result = pieces.join();
  if (unplaced.isNotEmpty) {
    result =
        '${result.trimRight()}\n\n### Images\n\n'
        '${unplaced.join('\n\n')}\n';
  }
  return result;
}
