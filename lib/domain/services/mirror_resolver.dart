import 'package:fread/core/constant/mirror_catalog.dart';
import 'package:fread/core/networks/failure.dart';
import 'package:fread/core/parsing/url_normalizer.dart';
import 'package:fread/domain/entities/mirror/mirror_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';

/// Chooses a mirror destination and remembers the last selection so fallback
/// can move to the next candidate without repeating a failed host.
class MirrorResolver {
  MirrorResolver({
    List<MirrorSourceEntity>? sources,
    Map<String, MirrorHealthEntity>? health,
    String? preferredId,
    this.autoFallback = true,
    this.onHealthChanged,
  }) : sources = sources ?? MirrorCatalog.defaults(),
       _health = Map.of(health ?? const {}),
       _preferredId = _canonicalizeId(
         sources ?? MirrorCatalog.defaults(),
         preferredId,
       );

  final List<MirrorSourceEntity> sources;
  final void Function(Map<String, MirrorHealthEntity> health)? onHealthChanged;
  Map<String, MirrorHealthEntity> _health;
  String? _preferredId;
  bool autoFallback;
  String? _lastOriginalUrl;
  String? _lastSourceId;

  static String? _canonicalizeId(
    List<MirrorSourceEntity> sources,
    String? id,
  ) {
    if (id == null || id.isEmpty) return null;
    return MirrorCatalog.byId(sources, id)?.id;
  }

  String? get preferredId => _preferredId;

  List<MirrorHealthEntity> get health => sources
      .map(
        (source) =>
            _health[source.id] ??
            MirrorHealthEntity(
              mirrorId: source.id,
              status: MirrorStatus.unknown,
            ),
      )
      .toList();

  MirrorHealthEntity healthFor(String id) {
    final canonical = MirrorCatalog.byId(sources, id)?.id ?? id;
    return _health[canonical] ?? MirrorHealthEntity(mirrorId: canonical);
  }

  void replaceHealth(Map<String, MirrorHealthEntity> health) {
    _health = Map.of(health);
  }

  void setPreferred(String? id) {
    _preferredId = _canonicalizeId(sources, id);
  }

  List<MirrorSourceEntity> get _ordered {
    final preferred = MirrorCatalog.byId(sources, _preferredId);
    final ordered = [...sources];
    if (preferred != null) {
      ordered.removeWhere((source) => source.id == preferred.id);
      ordered.insert(0, preferred);
    }
    return ordered;
  }

  MirrorSourceEntity? sourceForUrl(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null || uri.host.isEmpty) return null;
    final host = uri.host.toLowerCase();
    for (final source in sources) {
      if (source.displayUrl.toLowerCase() == host ||
          source.urlTemplate.toLowerCase().contains(host)) {
        return source;
      }
    }
    return null;
  }

  /// Resolves any target into a URL on the best available mirror.
  /// - When [autoFallback] is `false` and a preferred mirror is selected,
  ///   always tries the preferred mirror even if marked `down`.
  /// - When all mirrors are `down`, resets health once to avoid a dead end.
  String? resolve(String originalUrl) {
    final ordered = _ordered;
    if (ordered.isEmpty) return null;

    MirrorSourceEntity chosen;
    if (!autoFallback) {
      chosen = ordered.first;
    } else {
      final available = ordered.where((source) {
        return healthFor(source.id).status != MirrorStatus.down;
      }).toList();
      if (available.isNotEmpty) {
        chosen = available.first;
      } else {
        resetHealth();
        chosen = ordered.first;
      }
    }

    _lastOriginalUrl = originalUrl;
    _lastSourceId = chosen.id;
    return build(chosen, originalUrl);
  }

  /// Resolves [originalUrl] on [mirrorId] specifically.
  String? resolveOn(String mirrorId, String originalUrl) {
    final source = MirrorCatalog.byId(sources, mirrorId);
    if (source == null) return null;
    _lastOriginalUrl = originalUrl;
    _lastSourceId = source.id;
    return build(source, originalUrl);
  }

  /// Returns the next mirror candidate (preferring [preferKind] when set, e.g.
  /// trying native mirrors before WebView per `FEATURES.md §4`), skipping
  /// [attempted] and `down` mirrors. If all remaining candidates are `down`,
  /// resets health once and retries. Returns `null` when `!autoFallback` or no
  /// candidate remains.
  MirrorSourceEntity? nextFallbackSource({
    Set<String> attempted = const {},
    MirrorKind? preferKind,
  }) {
    if (!autoFallback) return null;
    if (sources.length <= 1) return null;
    final tried = {
      ...attempted.map((id) => MirrorCatalog.byId(sources, id)?.id ?? id),
      ?_lastSourceId,
    };

    var candidates = _ordered.where((s) => !tried.contains(s.id)).toList();
    if (candidates.isEmpty) return null;

    if (preferKind != null) {
      final preferred = candidates.where((s) => s.kind == preferKind).toList();
      final others = candidates.where((s) => s.kind != preferKind).toList();
      candidates = [...preferred, ...others];
    }

    final healthy = candidates
        .where((s) => healthFor(s.id).status != MirrorStatus.down)
        .toList();
    if (healthy.isNotEmpty) return healthy.first;

    // All remaining candidates are down: reset health once and retry.
    resetHealth();
    return candidates.first;
  }

  /// The next mirror URL not in [attempted], or `null` when the catalog is spent.
  String? nextFallback({
    Set<String> attempted = const {},
    MirrorKind? preferKind,
  }) {
    final original = _lastOriginalUrl;
    if (original == null) return null;
    final next = nextFallbackSource(
      attempted: attempted,
      preferKind: preferKind,
    );
    if (next == null) return null;
    _lastSourceId = next.id;
    return build(next, original);
  }

  String? currentSourceId() => _lastSourceId;

  String build(MirrorSourceEntity source, String target) {
    final absolute = _absoluteOriginal(target);
    if (source.kind == MirrorKind.native) {
      final base = source.urlTemplate
          .split('{url}')
          .first
          .replaceAll(RegExp(r'/+$'), '');
      if (target.startsWith('http://') || target.startsWith('https://')) {
        final mirror = sourceForUrl(target);
        if (mirror != null) {
          final path = Uri.parse(target).path.replaceAll(RegExp(r'^/+'), '');
          return '$base/$path';
        }
        return '$base/$target';
      }
      return '$base/${target.replaceAll(RegExp(r'^/+'), '')}';
    }
    return MirrorCatalog.buildUrl(source, absolute);
  }

  String _absoluteOriginal(String target) {
    if (target.startsWith('http://') || target.startsWith('https://')) {
      final source = sourceForUrl(target);
      if (source != null) {
        final path = Uri.parse(target).path.replaceAll(RegExp(r'^/+'), '');
        return UrlNormalizer.mediumUrlFromSlug(path);
      }
      return target;
    }
    return UrlNormalizer.mediumUrlFromSlug(target);
  }

  void reportSuccess([String? id]) {
    final raw = id ?? _lastSourceId;
    if (raw == null) return;
    final key = MirrorCatalog.byId(sources, raw)?.id ?? raw;
    _health[key] = healthFor(key).recordSuccess();
    _notifyHealth();
  }

  void reportSuccessWithLatency(String id, int latencyMs) {
    final key = MirrorCatalog.byId(sources, id)?.id ?? id;
    _health[key] = healthFor(key).recordSuccess(latency: latencyMs);
    _notifyHealth();
  }

  void reportFailure([
    String? id,
    String message = 'Request failed',
    ErrorCode? code,
  ]) {
    final raw = id ?? _lastSourceId;
    if (raw == null) return;
    final key = MirrorCatalog.byId(sources, raw)?.id ?? raw;
    _health[key] = healthFor(key).recordFailure(message, code: code);
    _notifyHealth();
  }

  void resetHealth([String? id]) {
    if (id == null) {
      for (final source in sources) {
        _health[source.id] = healthFor(source.id).reset();
      }
      _notifyHealth();
      return;
    }
    final key = MirrorCatalog.byId(sources, id)?.id ?? id;
    _health[key] = healthFor(key).reset();
    _notifyHealth();
  }

  void _notifyHealth() {
    onHealthChanged?.call(Map.unmodifiable(_health));
  }
}
