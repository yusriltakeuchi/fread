import 'package:fread/core/parsing/devalue_parser.dart';

final RegExp _resolveMarker = RegExp(r'resolve\(\s*\d+\s*,\s*\(\)\s*=>\s*');
final RegExp _kitMarker = RegExp(r'kit\.start\(\s*app\s*,\s*element\s*,\s*\{');
final RegExp _kitData = RegExp(r'data\s*:\s*\[');

/// Returns the first streamed `resolve(...)` payload that looks like a feed.
dynamic extractStreamedPayload(String html) {
  for (final match in _resolveMarker.allMatches(html)) {
    try {
      final parsed = parseJsLiteral(html, match.end);
      final value = parsed.value;
      if (value is List &&
          value.any((item) => item is Map && item.containsKey('items'))) {
        return value;
      }
    } on DevalueException {
      continue;
    }
  }
  throw DevalueException('no streamed feed payload found');
}

/// Returns `data:[...]` passed to SvelteKit's `kit.start`.
List<dynamic> extractKitData(String html) {
  final start = _findPayloadStart(html, _kitMarker);
  final matches = _kitData.allMatches(html, start);
  if (matches.isEmpty) throw DevalueException('kit data array not found');
  final match = matches.first;
  // `match.end - 1` points at the opening bracket.
  final parsed = parseJsLiteral(html, match.end - 1);
  final value = parsed.value;
  if (value is! List) throw DevalueException('kit data is not an array');
  return value;
}

/// Extracts and parses the first valid object/literal assigned to `key:`.
dynamic extractJsObject(String html, String key) {
  final marker = RegExp(r'(?<![\w$])' + RegExp.escape(key) + r'\s*:\s*');
  DevalueException? lastError;
  for (final match in marker.allMatches(html)) {
    try {
      final value = parseJsLiteral(html, match.end).value;
      if (value is Map || value is List) return value;
    } on DevalueException catch (error) {
      lastError = error;
      continue;
    }
  }
  throw lastError ?? DevalueException("'$key' not found");
}

/// Extracts the first string literal assigned to `key:`.
String? extractJsString(String html, String key) {
  final marker = RegExp(r'(?<![\w$])' + RegExp.escape(key) + r'\s*:\s*');
  for (final match in marker.allMatches(html)) {
    try {
      final value = parseJsLiteral(html, match.end).value;
      if (value is String) return value;
    } on DevalueException {
      continue;
    }
  }
  return null;
}

int _findPayloadStart(String html, RegExp marker) {
  final match = marker.firstMatch(html);
  if (match == null) throw DevalueException('payload marker not found in page');
  return match.end;
}

/// Fallback: parse the first `items: [` array that looks like feed cards.
List<dynamic> extractCardArrays(String html) {
  final marker = RegExp(r'(?<![\w$])items\s*:\s*\[');
  for (final match in marker.allMatches(html)) {
    try {
      final parsed = parseJsLiteral(html, match.end - 1);
      final value = parsed.value;
      if (value is List &&
          value.any(
            (item) =>
                item is Map &&
                (item.containsKey('slug') || item.containsKey('cardType')),
          )) {
        return value;
      }
    } on DevalueException {
      continue;
    }
  }
  return const [];
}
