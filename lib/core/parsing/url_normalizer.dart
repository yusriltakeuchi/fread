import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/networks/exceptions.dart';
import 'package:fread/core/parsing/text_utils.dart';

const Set<String> _trackingParams = {
  'utm_source',
  'utm_medium',
  'utm_campaign',
  'utm_term',
  'utm_content',
  'utm_id',
  'mc_cid',
  'mc_eid',
  'fbclid',
  'gclid',
  'gclsrc',
  'dclid',
  'igshid',
  'twclid',
  'ytclid',
  '_ga',
  'ref',
  'ref_src',
  'ref_url',
  'source',
  'src',
  'feature',
};

const Set<String> _knownMirrorHosts = {
  'freedium-mirror.cfd',
  'freedium.cfd',
  'freedium-mirror-web.vercel.app',
  'archive.ph',
  'archive.is',
  'archive.today',
};

final RegExp _markdownLink = RegExp(
  r'\[[^\]]*\]\((https?://[^)\s]+)\)',
  caseSensitive: false,
);
final RegExp _schemePrefix = RegExp(r'^([A-Za-z][A-Za-z0-9+.-]*):');
final RegExp _hostname = RegExp(
  r'^(?:[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\.)+[a-z]{2,}$',
);
final RegExp _controlChars = RegExp(r'[\x00-\x1F\x7F]');
final RegExp _invalidUrlChars = RegExp(r'[\s<>"`]');
final RegExp _slugPattern = RegExp(r'^[A-Za-z0-9_-]{4,}$');
final RegExp _pathPattern = RegExp(r'^[\w@.%+-]+(?:/[\w@.%+~-]+)+$');

abstract final class UrlNormalizer {
  /// Returns a clean absolute http(s) URL, or `null` when invalid.
  static String? normalize(String? raw) {
    if (raw == null) return null;
    var value = raw.trim().replaceAll(RegExp(r'^["\x27]+|["\x27]+$'), '');
    if (value.isEmpty) return null;

    final markdown = _markdownLink.firstMatch(value);
    if (markdown != null) {
      value = markdown.group(1) ?? '';
    } else if (value.contains(' ') || value.contains('\n')) {
      final extracted = extractFirstUrl(value);
      if (extracted == null) return null;
      value = extracted;
    } else {
      final schemeMatch = _schemePrefix.firstMatch(value);
      if (schemeMatch != null) {
        final beforeColon = schemeMatch.group(1) ?? '';
        final afterColon = value.substring(schemeMatch.end);
        final isBareHostWithPort =
            !afterColon.startsWith('//') &&
            beforeColon.contains('.') &&
            RegExp(r'^\d+(?:/|$|\?|#)').hasMatch(afterColon);
        if (isBareHostWithPort) {
          value = 'https://$value';
        } else {
          final scheme = beforeColon.toLowerCase();
          if (scheme != 'http' && scheme != 'https') return null;
        }
      } else if (!value.contains('://')) {
        value = 'https://$value';
      }
    }

    if (value.length > Endpoint.maxUrlLength) return null;
    if (_controlChars.hasMatch(value)) return null;
    if (_invalidUrlChars.hasMatch(value)) return null;

    final uri = Uri.tryParse(value);
    if (uri == null || !uri.hasScheme) return null;
    final scheme = uri.scheme.toLowerCase();
    if (scheme != 'http' && scheme != 'https') return null;
    if (uri.userInfo.isNotEmpty) return null;
    if (uri.hasPort && (uri.port <= 0 || uri.port > 65535)) return null;

    var host = uri.host.toLowerCase();
    if (host.endsWith('.')) host = host.substring(0, host.length - 1);
    if (!_hostname.hasMatch(host)) return null;

    return uri.replace(scheme: scheme, host: host).toString();
  }

  /// Removes tracking parameters and the fragment.
  static String canonicalize(String? raw) {
    final normalized = normalize(raw);
    if (normalized == null) return '';
    final uri = Uri.tryParse(normalized);
    if (uri == null || uri.host.isEmpty) return '';

    final query = <String, String>{};
    for (final entry in uri.queryParametersAll.entries) {
      if (_trackingParams.contains(entry.key.toLowerCase())) continue;
      if (entry.value.isEmpty) continue;
      query[entry.key] = entry.value.first;
    }

    var host = uri.host.toLowerCase();
    if (host.endsWith('.')) host = host.substring(0, host.length - 1);

    return Uri(
      scheme: uri.scheme.toLowerCase(),
      host: host,
      port: uri.hasPort ? uri.port : null,
      path: uri.path,
      queryParameters: query.isEmpty ? null : query,
    ).toString();
  }

  /// True if [raw] points to Medium (`medium.com` or `*.medium.com`) or a
  /// known Freedium/Archive mirror host.
  static bool isMediumOrMirrorUrl(
    String? raw, {
    String baseUrl = Endpoint.mirrorBase,
  }) {
    final normalized = normalize(raw);
    if (normalized == null) return false;
    final uri = Uri.tryParse(normalized);
    if (uri == null) return false;
    var host = uri.host.toLowerCase();
    if (host.endsWith('.')) host = host.substring(0, host.length - 1);
    if (host == 'medium.com' || host.endsWith('.medium.com')) return true;
    if (_knownMirrorHosts.contains(host)) return true;
    final baseHost = Uri.tryParse(baseUrl)?.host.toLowerCase();
    if (baseHost != null && baseHost.isNotEmpty && host == baseHost) {
      return true;
    }
    return false;
  }

  /// Turns a URL, freedium URL, markdown link, share text, or bare slug into a
  /// mirror path.
  static String normalizeTarget(
    String raw, {
    String baseUrl = Endpoint.mirrorBase,
    bool requireMediumHost = false,
  }) {
    var target = raw.trim().replaceAll(RegExp(r'^["\x27]+|["\x27]+$'), '');
    if (target.isEmpty) {
      throw const InvalidTargetException(
        'Give me a URL, freedium link, or post slug.',
      );
    }

    // Markdown links & share prose with an embedded URL.
    final markdown = _markdownLink.firstMatch(target);
    if (markdown != null) {
      target = markdown.group(1) ?? '';
    } else if (target.contains(' ') || target.contains('\n')) {
      final extracted = extractFirstUrl(target);
      if (extracted == null) {
        throw InvalidTargetException("Could not understand '$raw'.");
      }
      target = extracted;
    }

    final base = baseUrl.replaceAll(RegExp(r'/+$'), '');
    if (target.startsWith('$base/')) {
      target = target.substring(base.length + 1);
    } else if (target.startsWith(base)) {
      target = target.substring(base.length).replaceFirst(RegExp(r'^/+'), '');
    }
    target = target.replaceFirst(RegExp(r'^/+'), '');

    // Reject dangerous / non-http(s) schemes BEFORE promoting to https://.
    final schemeMatch = _schemePrefix.firstMatch(target);
    if (schemeMatch != null) {
      final beforeColon = schemeMatch.group(1) ?? '';
      final afterColon = target.substring(schemeMatch.end);
      final isBareHostWithPort =
          !afterColon.startsWith('//') &&
          beforeColon.contains('.') &&
          RegExp(r'^\d+(?:/|$|\?|#)').hasMatch(afterColon);
      if (!isBareHostWithPort) {
        final scheme = beforeColon.toLowerCase();
        if (scheme != 'http' && scheme != 'https') {
          throw InvalidTargetException("'$raw' uses an unsupported link scheme.");
        }
      }
    }

    if (target.startsWith('http://') || target.startsWith('https://')) {
      final canonical = canonicalize(target);
      if (canonical.isEmpty) {
        throw InvalidTargetException("'$raw' is not a valid URL.");
      }
      if (requireMediumHost &&
          !isMediumOrMirrorUrl(canonical, baseUrl: baseUrl)) {
        throw const InvalidTargetException('Enter a Medium link.');
      }
      return canonical;
    }
    if (target.startsWith('freedium-mirror.cfd/')) {
      final canonical = canonicalize('https://$target');
      if (canonical.isEmpty) {
        throw InvalidTargetException("'$raw' is not a valid URL.");
      }
      return canonical;
    }
    if (!target.contains('/') && !target.contains('.')) {
      if (!_slugPattern.hasMatch(target)) {
        throw InvalidTargetException(
          "'$target' does not look like a slug or URL.",
        );
      }
      return target;
    }
    if (target.split('/').first.contains('.')) {
      final canonical = canonicalize('https://$target');
      if (canonical.isEmpty) {
        throw InvalidTargetException("'$raw' is not a valid URL.");
      }
      if (requireMediumHost &&
          !isMediumOrMirrorUrl(canonical, baseUrl: baseUrl)) {
        throw const InvalidTargetException('Enter a Medium link.');
      }
      return canonical;
    }
    if (_pathPattern.hasMatch(target)) return target;
    throw InvalidTargetException("Could not understand '$raw'.");
  }

  /// Converts a Medium URL into the equivalent mirror URL.
  static String toMirror(
    String raw, {
    String baseUrl = Endpoint.mirrorBase,
    bool requireMediumHost = false,
  }) {
    var original = raw.trim().replaceAll(RegExp(r'^["\x27]+|["\x27]+$'), '');
    if (original.isEmpty) {
      throw const InvalidTargetException(
        'Paste a Medium article URL to convert.',
      );
    }
    final base = baseUrl.replaceAll(RegExp(r'/+$'), '');
    if (original.startsWith(base)) {
      final normalized = normalize(original);
      if (normalized == null) {
        throw InvalidTargetException("'$raw' is not a valid article URL.");
      }
      return Uri.parse(normalized).removeFragment().toString();
    }
    if (original.startsWith('freedium-mirror.cfd/')) {
      final normalized = normalize('https://$original');
      if (normalized == null) {
        throw InvalidTargetException("'$raw' is not a valid article URL.");
      }
      return Uri.parse(normalized).removeFragment().toString();
    }

    final canonical = canonicalize(original);
    if (canonical.isEmpty) {
      throw InvalidTargetException("'$raw' is not a valid article URL.");
    }
    if (requireMediumHost &&
        !isMediumOrMirrorUrl(canonical, baseUrl: baseUrl)) {
      throw const InvalidTargetException('Enter a Medium link.');
    }
    final cleaned = Uri.parse(canonical).removeFragment().toString();
    return '$base/$cleaned';
  }

  /// Path used by the mirror, keeping the original scheme and host.
  static String mirrorPath(String raw, {String baseUrl = Endpoint.mirrorBase}) {
    final target = normalizeTarget(raw, baseUrl: baseUrl);
    if (target.startsWith('http://') || target.startsWith('https://')) {
      return target;
    }
    return '${baseUrl.replaceAll(RegExp(r'/+$'), '')}/$target';
  }

  static String mediumUrlFromSlug(String slug) {
    final clean = slug.replaceFirst(RegExp(r'^/+'), '');
    if (clean.startsWith('http://') || clean.startsWith('https://')) {
      return clean;
    }
    return 'https://medium.com/$clean';
  }
}
