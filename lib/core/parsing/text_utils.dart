import 'dart:convert';

final RegExp _tagPattern = RegExp(r'<[^>]+>');
final RegExp _whitespace = RegExp(r'\s+');
final RegExp _linkPattern = RegExp(r'!?\[([^\]]*)\]\([^)]*\)');
final RegExp _figurePattern = RegExp(
  r'<figure\b[^>]*>.*?</figure>',
  caseSensitive: false,
  dotAll: true,
);
final RegExp _picturePattern = RegExp(
  r'<picture\b[^>]*>.*?</picture>',
  caseSensitive: false,
  dotAll: true,
);
final RegExp _rawImgPattern = RegExp(r'<img\b[^>]*>', caseSensitive: false);
final RegExp _blankLines = RegExp(r'\n{3,}');
final RegExp _urlPattern = RegExp(
  r'https?://[^\s<>"\])}]+',
  caseSensitive: false,
);

const Map<String, String> _entities = {
  'amp': '&',
  'lt': '<',
  'gt': '>',
  'quot': '"',
  'apos': "'",
  'nbsp': ' ',
  'ndash': '–',
  'mdash': '—',
  'hellip': '…',
  'rsquo': '’',
  'lsquo': '‘',
  'ldquo': '“',
  'rdquo': '”',
  'copy': '©',
  'reg': '®',
  'trade': '™',
  'bull': '•',
  'middot': '·',
  'laquo': '«',
  'raquo': '»',
  'times': '×',
  'divide': '÷',
  'plusmn': '±',
  'euro': '€',
  'pound': '£',
  'yen': '¥',
};

const Map<String, int> _namedTimezoneHours = {
  'GMT': 0,
  'UTC': 0,
  'Z': 0,
  'EST': -5,
  'EDT': -4,
  'CST': -6,
  'CDT': -5,
  'MST': -7,
  'MDT': -6,
  'PST': -8,
  'PDT': -7,
  'CET': 1,
  'CEST': 2,
  'WIB': 7,
  'WITA': 8,
  'WIT': 9,
};

String unescapeHtml(String value) {
  if (!value.contains('&')) return value;
  return value.replaceAllMapped(RegExp(r'&(#x?[0-9a-fA-F]+|[a-zA-Z]+);'), (
    match,
  ) {
    final entity = match.group(1) ?? '';
    final full = match.group(0) ?? '';
    if (entity.startsWith('#x') || entity.startsWith('#X')) {
      final code = int.tryParse(entity.substring(2), radix: 16);
      return code == null ? full : String.fromCharCode(code);
    }
    if (entity.startsWith('#')) {
      final code = int.tryParse(entity.substring(1));
      return code == null ? full : String.fromCharCode(code);
    }
    return _entities[entity.toLowerCase()] ?? full;
  });
}

/// Decodes HTML entities, removes tags, and collapses whitespace.
String cleanText(Object? value) {
  if (value == null) return '';
  final unescaped = unescapeHtml(value.toString());
  final stripped = unescaped.replaceAll(_tagPattern, ' ');
  return stripped.replaceAll(_whitespace, ' ').trim();
}

/// Parses an ISO-8601 string, RFC-822 date, or numeric epoch timestamp to UTC.
DateTime? parseDateTime(Object? value) {
  if (value == null) return null;
  if (value is num) {
    final seconds = value.toDouble();
    if (!seconds.isFinite) return null;
    // Heuristic: values > 1e12 are already milliseconds.
    final ms = seconds.abs() > 1e12
        ? seconds.round()
        : (seconds * 1000).round();
    return DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true);
  }
  final text = value.toString().trim();
  if (text.isEmpty) return null;
  final iso = DateTime.tryParse(text);
  if (iso != null) return iso.toUtc();
  return parseRfc822Date(text);
}

const List<String> _months = [
  'jan',
  'feb',
  'mar',
  'apr',
  'may',
  'jun',
  'jul',
  'aug',
  'sep',
  'oct',
  'nov',
  'dec',
];

/// Parses RFC-822 (RSS `pubDate`) without `intl`.
DateTime? parseRfc822Date(String? value) {
  final text = (value ?? '').trim();
  if (text.isEmpty) return null;
  final match = RegExp(
    r'^(?:[A-Za-z]{3},\s*)?(\d{1,2})\s+([A-Za-z]{3})\s+(\d{2,4})\s+'
    r'(\d{1,2}):(\d{2})(?::(\d{2}))?\s*([+-]\d{4}|[A-Za-z]{1,4})?',
  ).firstMatch(text);
  if (match == null) return null;
  final day = int.tryParse(match.group(1) ?? '');
  final month = _months.indexOf((match.group(2) ?? '').toLowerCase()) + 1;
  var year = int.tryParse(match.group(3) ?? '');
  final hour = int.tryParse(match.group(4) ?? '');
  final minute = int.tryParse(match.group(5) ?? '');
  final second = int.tryParse(match.group(6) ?? '0');
  if (day == null ||
      month <= 0 ||
      year == null ||
      hour == null ||
      minute == null ||
      second == null) {
    return null;
  }
  if (year < 100) year += year >= 70 ? 1900 : 2000;
  if (hour < 0 || hour > 23 || minute < 0 || minute > 59 || second < 0 || second > 60) {
    return null;
  }
  final probe = DateTime.utc(year, month, day);
  if (probe.year != year || probe.month != month || probe.day != day) {
    return null;
  }

  final zone = (match.group(7) ?? 'GMT').toUpperCase();
  var offset = Duration.zero;
  final zoneMatch = RegExp(r'^([+-])(\d{2})(\d{2})$').firstMatch(zone);
  if (zoneMatch != null) {
    final sign = zoneMatch.group(1) == '-' ? -1 : 1;
    final zh = int.tryParse(zoneMatch.group(2) ?? '0') ?? 0;
    final zm = int.tryParse(zoneMatch.group(3) ?? '0') ?? 0;
    offset = Duration(hours: sign * zh, minutes: sign * zm);
  } else if (_namedTimezoneHours.containsKey(zone)) {
    offset = Duration(hours: _namedTimezoneHours[zone]!);
  }
  return DateTime.utc(
    year,
    month,
    day,
    hour,
    minute,
    second.clamp(0, 59),
  ).subtract(offset);
}

int parseCountValue(Object? value, [int fallback = 0]) {
  if (value is bool) return fallback;
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) {
    final match = RegExp(r'\d+').firstMatch(value);
    if (match != null) return int.tryParse(match.group(0) ?? '') ?? fallback;
  }
  return fallback;
}

String formatCount(int? value) {
  if (value == null || value <= 0) return '—';
  if (value >= 1000000) return '${(value / 1000000).toStringAsFixed(1)}M';
  if (value >= 1000) return '${(value / 1000).toStringAsFixed(0)}k';
  return '$value';
}

String formatBytes(int bytes) {
  if (bytes <= 0) return '0 B';
  if (bytes >= 1024 * 1024 * 1024) {
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }
  if (bytes >= 1024 * 1024) {
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
  if (bytes >= 1024) return '${(bytes / 1024).toStringAsFixed(0)} KB';
  return '$bytes B';
}

/// Turns a relative URL into an absolute one against [base].
String? absoluteUrl(String base, Object? value) {
  if (value is! String) return null;
  final text = value.trim();
  if (text.isEmpty) return null;
  if (text.toLowerCase().startsWith('data:')) return null;
  if (text.startsWith('http://') || text.startsWith('https://')) return text;
  if (text.startsWith('//')) return 'https:$text';
  if (text.startsWith('/')) {
    return '${base.replaceAll(RegExp(r'/+$'), '')}$text';
  }
  return text;
}

/// Drops raw image markup that the mirror sometimes leaves in Markdown.
String stripImageHtml(String markdown) {
  var text = markdown;
  if (text.contains('<')) {
    text = text.replaceAllMapped(_figurePattern, (match) {
      final block = match.group(0) ?? '';
      return block.toLowerCase().contains('<img') ? '' : block;
    });
    text = text.replaceAll(_picturePattern, '');
    text = text.replaceAll(_rawImgPattern, '');
  }
  return text
      .replaceAll(_blankLines, '\n\n')
      .replaceAll(RegExp(r'^\n+|\n+$'), '')
      .trim();
}

/// Pragmatic Markdown → plain text for previews and exports.
String markdownToText(String markdown) {
  var text = markdown.replaceAll('\r\n', '\n');
  text = text.replaceAll(RegExp(r'```[^\n]*\n'), '');
  text = text.replaceAll('```', '');
  text = text.replaceAllMapped(_linkPattern, (m) => m.group(1) ?? '');
  text = text.replaceAll(RegExp(r'^\s{0,3}#{1,6}\s*', multiLine: true), '');
  text = text.replaceAll(RegExp(r'^\s{0,3}>\s?', multiLine: true), '');
  text = text.replaceAll(
    RegExp(
      r'^\s{0,3}(?:(?:\*\s*){3,}|(?:-\s*){3,}|(?:_\s*){3,})$',
      multiLine: true,
    ),
    '',
  );
  text = text.replaceAll('**', '').replaceAll('__', '');
  text = text.replaceAll(RegExp(r'(?<!\w)[*_]([^*_\n]+)[*_](?!\w)'), r'$1');
  text = text.replaceAll('`', '');
  text = text.replaceAll(_blankLines, '\n\n');
  return text.trim();
}

/// Extracts the first http(s) URL from arbitrary shared text.
String? extractFirstUrl(String? text) {
  if (text == null) return null;
  final match = _urlPattern.firstMatch(text);
  if (match == null) return null;
  var url = match.group(0) ?? '';
  while (url.isNotEmpty && '.,;:!?)]}\'"'.contains(url[url.length - 1])) {
    url = url.substring(0, url.length - 1);
  }
  return url.isEmpty ? null : url;
}

String truncate(String value, int max) {
  if (max <= 0) return '';
  if (value.length <= max) return value;
  return '${value.substring(0, max - 1).trimRight()}…';
}

/// Produces a filesystem-safe stem of at most [maxLength] ASCII characters
/// (never appending Unicode ellipsis).
String slugifyFileName(String value, {int maxLength = 48}) {
  final cleaned = value.replaceAll(RegExp(r'[^\w.-]'), '-');
  final compact = cleaned
      .replaceAll(RegExp(r'-+'), '-')
      .replaceAll(RegExp(r'^-+|-+$'), '');
  if (compact.isEmpty) return 'file';
  if (compact.length <= maxLength) return compact;
  return compact.substring(0, maxLength).replaceAll(RegExp(r'-+$'), '');
}

String decodeUtf8(List<int> bytes) {
  try {
    return utf8.decode(bytes, allowMalformed: true);
  } on FormatException {
    return '';
  }
}
