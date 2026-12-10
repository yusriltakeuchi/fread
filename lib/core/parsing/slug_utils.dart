final RegExp _idPattern = RegExp(r'-[0-9a-fA-F]{6,}$');
final RegExp _fileDayPattern = RegExp(r'posts-(\d{4})-(\d{2})-(\d{2})\.xml');
final RegExp _pathDayPattern = RegExp(r'/posts/(\d{4})/(\d{2})/(\d{2})(?:/|\.xml|$)');

String _safeDecode(String input) {
  try {
    return Uri.decodeComponent(input);
  } on ArgumentError {
    return input;
  }
}

/// Flattens a Medium URL into searchable words (title + author path).
String slugText(String url) {
  var path = Uri.tryParse(url)?.path ?? url;
  path = _safeDecode(path).replaceAll(RegExp(r'^/+|/+$'), '');
  path = path.replaceAll(RegExp(r'[-_/]+'), ' ');
  return path.replaceAll(RegExp(r'\s+'), ' ').trim().toLowerCase();
}

/// A human-readable Title Case title derived from the final URL segment.
String titleFromSlug(String url) {
  var segment = Uri.tryParse(url)?.path ?? url;
  segment = segment.replaceAll(RegExp(r'/+$'), '').split('/').last;
  segment = _safeDecode(segment).replaceAll(_idPattern, '');
  final words = segment
      .replaceAll(RegExp(r'[-_]+'), ' ')
      .split(RegExp(r'\s+'))
      .where((word) => word.isNotEmpty)
      .toList();
  if (words.isEmpty) return Uri.tryParse(url)?.path ?? url;
  return words
      .map(
        (word) =>
            word.length == 1
                ? word.toUpperCase()
                : '${word[0].toUpperCase()}${word.substring(1)}',
      )
      .join(' ');
}

DateTime? dayFromSitemapUrl(String url) {
  final match =
      _fileDayPattern.firstMatch(url) ?? _pathDayPattern.firstMatch(url);
  if (match == null) return null;
  final year = int.tryParse(match.group(1) ?? '');
  final month = int.tryParse(match.group(2) ?? '');
  final day = int.tryParse(match.group(3) ?? '');
  if (year == null || month == null || day == null) return null;
  if (month < 1 || month > 12 || day < 1 || day > 31) return null;
  final date = DateTime.utc(year, month, day);
  if (date.year != year || date.month != month || date.day != day) return null;
  return date;
}

String slugFromUrl(String url) {
  final path = Uri.tryParse(url)?.path ?? url;
  return path.replaceAll(RegExp(r'^/+'), '');
}
