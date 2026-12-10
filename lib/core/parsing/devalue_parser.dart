/// A small recursive-descent parser for the JavaScript literal subset that
/// SvelteKit's `devalue` emits. It never evaluates code.
library;

class DevalueException implements Exception {
  DevalueException(this.message);
  final String message;

  @override
  String toString() => 'DevalueException: $message';
}

class DevalueParser {
  DevalueParser(this.text, [this.pos = 0]);

  final String text;
  int pos;

  static const String _whitespace = ' \t\r\n\u00a0\ufeff';

  dynamic parse() => parseValue();

  dynamic parseValue() {
    _skipWhitespace();
    if (pos >= text.length) throw _error('unexpected end of input');
    final char = text[pos];
    if (char == '"') return _parseString();
    if (char == '[') return _parseArray();
    if (char == '{') return _parseObject();
    if (char == '-' || _isDigit(char)) return _parseNumber();
    if (_isIdentifierStart(char)) {
      final ident = _parseIdentifier();
      switch (ident) {
        case 'true':
          return true;
        case 'false':
          return false;
        case 'null':
          return null;
        case 'void':
          parseValue();
          return null;
        default:
          return ident;
      }
    }
    throw _error('unexpected character "$char"');
  }

  DynamicMap _parseObject() {
    _expect('{');
    final values = <String, dynamic>{};
    while (true) {
      _skipWhitespace();
      if (_peek() == '}') {
        pos++;
        return values;
      }
      final key = _peek() == '"' ? _parseString() : _parseIdentifier();
      _expect(':');
      values[key] = parseValue();
      _skipWhitespace();
      final char = _peek();
      if (char == ',') {
        pos++;
        continue;
      }
      if (char == '}') {
        pos++;
        return values;
      }
      throw _error("expected ',' or '}' but found '$char'");
    }
  }

  List<dynamic> _parseArray() {
    _expect('[');
    final values = <dynamic>[];
    while (true) {
      _skipWhitespace();
      if (_peek() == ']') {
        pos++;
        return values;
      }
      values.add(parseValue());
      _skipWhitespace();
      final char = _peek();
      if (char == ',') {
        pos++;
        continue;
      }
      if (char == ']') {
        pos++;
        return values;
      }
      throw _error("expected ',' or ']' but found '$char'");
    }
  }

  String _parseString() {
    _expect('"');
    final buffer = StringBuffer();
    while (pos < text.length) {
      final char = text[pos++];
      if (char == '"') return buffer.toString();
      if (char != r'\') {
        buffer.write(char);
        continue;
      }
      if (pos >= text.length) break;
      final escape = text[pos++];
      if (escape == 'u') {
        buffer.write(_parseUnicodeEscape());
      } else if (escape == 'x') {
        final raw = _slice(pos, 2);
        pos += 2;
        final code = int.tryParse(raw, radix: 16);
        buffer.write(code == null ? '\\x$raw' : String.fromCharCode(code));
      } else {
        const escapes = {
          'n': '\n',
          't': '\t',
          'r': '\r',
          'b': '\b',
          'f': '\f',
          'v': '\v',
          '0': '\x00',
          '/': '/',
          '"': '"',
          r'\': r'\',
          '\n': '',
        };
        buffer.write(escapes[escape] ?? escape);
      }
    }
    throw _error('unterminated string');
  }

  String _parseUnicodeEscape() {
    final raw = _slice(pos, 4);
    pos += 4;
    final code = int.tryParse(raw, radix: 16);
    if (code == null) return '\\u$raw';
    if (code >= 0xD800 && code <= 0xDBFF && _slice(pos, 2) == r'\u') {
      final lowRaw = _slice(pos + 2, 4);
      final low = int.tryParse(lowRaw, radix: 16);
      if (low != null && low >= 0xDC00 && low <= 0xDFFF) {
        pos += 6;
        final combined = 0x10000 + ((code - 0xD800) << 10) + (low - 0xDC00);
        return String.fromCharCode(combined);
      }
    }
    return String.fromCharCode(code);
  }

  num _parseNumber() {
    _skipWhitespace();
    final match = RegExp(
      r'-?(?:\d+\.\d*|\.\d+|\d+)(?:[eE][+-]?\d+)?',
    ).matchAsPrefix(text, pos);
    if (match == null) throw _error('invalid number');
    final raw = match.group(0)!;
    pos = match.end;
    if (raw.contains('.') || raw.toLowerCase().contains('e')) {
      return double.tryParse(raw) ?? 0;
    }
    return int.tryParse(raw) ?? 0;
  }

  String _parseIdentifier() {
    _skipWhitespace();
    final match = RegExp(r'[A-Za-z_$][A-Za-z0-9_$]*').matchAsPrefix(text, pos);
    if (match == null) throw _error('invalid identifier');
    pos = match.end;
    return match.group(0)!;
  }

  void _skipWhitespace() {
    while (pos < text.length && _whitespace.contains(text[pos])) {
      pos++;
    }
  }

  String _peek() {
    if (pos >= text.length) throw _error('unexpected end of input');
    return text[pos];
  }

  void _expect(String char) {
    _skipWhitespace();
    if (pos >= text.length || text[pos] != char) {
      throw _error("expected '$char'");
    }
    pos++;
  }

  String _slice(int start, int length) {
    if (start >= text.length) return '';
    final end = (start + length).clamp(0, text.length);
    return text.substring(start, end);
  }

  bool _isDigit(String char) =>
      char.codeUnitAt(0) >= 48 && char.codeUnitAt(0) <= 57;

  bool _isIdentifierStart(String char) {
    final code = char.codeUnitAt(0);
    return (code >= 65 && code <= 90) ||
        (code >= 97 && code <= 122) ||
        char == r'_' ||
        char == r'$';
  }

  DevalueException _error(String message) {
    final start = (pos - 30).clamp(0, text.length);
    final end = (pos + 50).clamp(0, text.length);
    final snippet = text.substring(start, end).replaceAll('\n', ' ');
    return DevalueException('$message at offset $pos: ...$snippet...');
  }
}

typedef DynamicMap = Map<String, dynamic>;

/// Parses one JavaScript literal starting at [pos].
({dynamic value, int end}) parseJsLiteral(String text, [int pos = 0]) {
  final parser = DevalueParser(text, pos);
  final value = parser.parse();
  return (value: value, end: parser.pos);
}
