import 'dart:convert';

import 'package:crypto/crypto.dart';

abstract final class HashUtils {
  static String sha1Text(String value) =>
      sha1.convert(utf8.encode(value)).toString();

  static String sha1Bytes(List<int> bytes) => sha1.convert(bytes).toString();

  /// Stable, filesystem-safe directory key for an article URL.
  static String articleKey(String canonicalUrl) => sha1Text(canonicalUrl);
}
