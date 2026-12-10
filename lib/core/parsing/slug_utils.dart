final RegExp _idPattern = RegExp(r'-[0-9a-fA-F]{8,}$');
final RegExp _dayPattern = RegExp(r'posts-(\d{4})-(\d{2})-(\d{2})\.xml$');

/// Flattens a Medium URL into searchable words (title + author path).
String slugText(String url) {
  var path = Uri.tryParse(url)?.path ?? url;
  path = Uri.decodeComponent(path).replaceAll(RegExp(r'^/+|/+$'), '');
  path = path.replaceAll(_idPattern, '');
  path = path.replaceAll(RegExp(r'[-_/]+'), ' ');
  return path.replaceAll(RegExp(r'\s+'), ' ').trim().toLowerCase();
}

/// A human-readable title derived from the final URL segment.
String titleFromSlug(String url) {
  var segment = Uri.tryParse(url)?.path ?? url;
  segment = segment.replaceAll(RegExp(r'/+$'), '').split('/').last;
  segment = Uri.decodeComponent(segment).replaceAll(_idPattern, '');
  var text = segment.replaceAll(RegExp(r'[-_]+'), ' ');
  text = text.replaceAll(RegExp(r'\s+'), ' ').trim();
  if (text.isEmpty) return Uri.tryParse(url)?.path ?? url;
  return text[0].toUpperCase() + text.substring(1);
}

DateTime? dayFromSitemapUrl(String url) {
  final match = _dayPattern.firstMatch(url);
  if (match == null) return null;
  final year = int.tryParse(match.group(1)!);
  final month = int.tryParse(match.group(2)!);
  final day = int.tryParse(match.group(3)!);
  if (year == null || month == null || day == null) return null;
  if (month < 1 || month > 12 || day < 1 || day > 31) return null;
  return DateTime.utc(year, month, day);
}

String slugFromUrl(String url) {
  final path = Uri.tryParse(url)?.path ?? url;
  return path.replaceAll(RegExp(r'^/+'), '');
}
