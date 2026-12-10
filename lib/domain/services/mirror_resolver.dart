import 'package:fread/core/constant/mirror_catalog.dart';
import 'package:fread/core/parsing/url_normalizer.dart';
import 'package:fread/domain/entities/mirror/mirror_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';

/// Chooses a mirror destination and remembers the last selection so fallback
/// can move to the next candidate without repeating a failed host.
class MirrorResolver {
  MirrorResolver({
    List<MirrorSourceEntity>? sources,
    Map<String, MirrorHealthEntity>? health,
    this._preferredId,
    this.autoFallback = true,
  }) : sources = sources ?? MirrorCatalog.defaults(),
       _health = Map.of(health ?? const {});

  final List<MirrorSourceEntity> sources;
  Map<String, MirrorHealthEntity> _health;
  String? _preferredId;
  bool autoFallback;
  String? _lastOriginalUrl;
  String? _lastSourceId;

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

  MirrorHealthEntity healthFor(String id) =>
      _health[id] ?? MirrorHealthEntity(mirrorId: id);

  void replaceHealth(Map<String, MirrorHealthEntity> health) {
    _health = Map.of(health);
  }

  void setPreferred(String? id) => _preferredId = id;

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
    for (final source in sources) {
      if (source.displayUrl == uri.host ||
          source.urlTemplate.contains(uri.host)) {
        return source;
      }
    }
    return null;
  }

  /// Resolves any target into a URL on the best available mirror.
  String? resolve(String originalUrl) {
    final ordered = _ordered;
    if (ordered.isEmpty) return null;
    final available = ordered.where((source) {
      final status = healthFor(source.id).status;
      return status != MirrorStatus.down;
    }).toList();
    final source = available.isNotEmpty ? available.first : ordered.first;
    _lastOriginalUrl = originalUrl;
    _lastSourceId = source.id;
    return build(source, originalUrl);
  }

  /// Resolves [originalUrl] on [mirrorId] specifically.
  String? resolveOn(String mirrorId, String originalUrl) {
    final source = MirrorCatalog.byId(sources, mirrorId);
    if (source == null) return null;
    _lastOriginalUrl = originalUrl;
    _lastSourceId = source.id;
    return build(source, originalUrl);
  }

  /// The next mirror not in [attempted], or `null` when the catalog is spent.
  String? nextFallback({Set<String> attempted = const {}}) {
    final original = _lastOriginalUrl;
    if (original == null) return null;
    for (final source in _ordered) {
      if (source.id == _lastSourceId) continue;
      if (attempted.contains(source.id)) continue;
      if (!autoFallback) return null;
      _lastSourceId = source.id;
      return build(source, original);
    }
    return null;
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
    return source.urlTemplate.replaceAll(
      '{url}',
      Uri.encodeComponent(absolute),
    );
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
    final key = id ?? _lastSourceId;
    if (key == null) return;
    final current = healthFor(key);
    _health[key] = current.recordSuccess();
  }

  void reportSuccessWithLatency(String id, int latencyMs) {
    _health[id] = healthFor(id).recordSuccess(latency: latencyMs);
  }

  void reportFailure([String? id, String message = 'Request failed']) {
    final key = id ?? _lastSourceId;
    if (key == null) return;
    _health[key] = healthFor(key).recordFailure(message);
  }

  void resetHealth([String? id]) {
    if (id == null) {
      for (final source in sources) {
        _health[source.id] = healthFor(source.id).reset();
      }
      return;
    }
    _health[id] = healthFor(id).reset();
  }
}
