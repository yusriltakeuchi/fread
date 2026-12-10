import 'package:flutter_test/flutter_test.dart';
import 'package:fread/core/constant/mirror_catalog.dart';
import 'package:fread/core/networks/failure.dart';
import 'package:fread/domain/entities/mirror/mirror_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/services/mirror_resolver.dart';

void main() {
  group('MirrorResolver', () {
    test('resolves a Medium URL on the default native mirror', () {
      final resolver = MirrorResolver();
      final url = resolver.resolve('https://medium.com/@writer/a-post-abc123');
      expect(
        url,
        'https://freedium-mirror.cfd/https://medium.com/@writer/a-post-abc123',
      );
      expect(resolver.currentSourceId(), 'freedium');
    });

    test('preferred mirror is used first and supports legacy alias IDs', () {
      final resolver = MirrorResolver()..setPreferred('freedium-legacy');
      final url = resolver.resolve('https://medium.com/@writer/a-post-abc123');
      expect(
        url,
        'https://freedium.cfd/https://medium.com/@writer/a-post-abc123',
      );
      expect(resolver.currentSourceId(), 'freedium-legacy');

      // Backward-compat alias `freedium-cfd` maps to `freedium-legacy`.
      final aliased = MirrorResolver()..setPreferred('freedium-cfd');
      aliased.resolve('https://medium.com/@writer/a-post-abc123');
      expect(aliased.currentSourceId(), 'freedium-legacy');
    });

    test('a down mirror is skipped when others are available and autoFallback is on', () {
      final resolver = MirrorResolver()
        ..replaceHealth({
          'freedium': const MirrorHealthEntity(
            mirrorId: 'freedium',
            status: MirrorStatus.down,
          ),
        });
      final url = resolver.resolve('https://medium.com/@writer/a-post-abc123');
      expect(url, isNot(contains('freedium-mirror.cfd')));
      expect(resolver.currentSourceId(), isNot('freedium'));
    });

    test('resolve honours preferred mirror even when down if autoFallback is off', () {
      final resolver = MirrorResolver(autoFallback: false)
        ..replaceHealth({
          'freedium': const MirrorHealthEntity(
            mirrorId: 'freedium',
            status: MirrorStatus.down,
          ),
        });
      final url = resolver.resolve('https://medium.com/@writer/a-post-abc123');
      expect(url, contains('freedium-mirror.cfd'));
      expect(resolver.currentSourceId(), 'freedium');
    });

    test('resolve resets health once when every mirror is down', () {
      final allDown = {
        for (final s in MirrorCatalog.defaults())
          s.id: MirrorHealthEntity(
            mirrorId: s.id,
            status: MirrorStatus.down,
            consecutiveFailures: 3,
          ),
      };
      final resolver = MirrorResolver()..replaceHealth(allDown);
      final url = resolver.resolve('https://medium.com/@writer/a-post-abc123');
      expect(url, isNotEmpty);
      expect(resolver.healthFor('freedium').status, MirrorStatus.unknown);
    });

    test('resolveOn targets a specific mirror with proper URL encoding', () {
      final resolver = MirrorResolver();
      final archiveUrl = resolver.resolveOn(
        'archive-ph',
        'https://medium.com/@writer/a-post',
      );
      expect(archiveUrl, 'https://archive.ph/newest/https://medium.com/@writer/a-post');
      expect(resolver.resolveOn('missing', 'https://medium.com/x'), isNull);
    });

    test('nextFallback moves to another mirror and honours attempted and preferKind', () {
      final resolver = MirrorResolver();
      resolver.resolve('https://medium.com/@writer/a-post-abc123');

      final nextNative = resolver.nextFallbackSource(
        preferKind: MirrorKind.native,
      );
      expect(nextNative, isNotNull);
      expect(nextNative!.kind, MirrorKind.native);
      expect(nextNative.id, isNot('freedium'));

      final next = resolver.nextFallback();
      expect(next, isNotNull);
      expect(resolver.currentSourceId(), isNot('freedium'));

      final exhausted = resolver.nextFallback(
        attempted: MirrorCatalog.defaults().map((source) => source.id).toSet(),
      );
      expect(exhausted, isNull);
    });

    test('nextFallback is disabled when auto fallback is off', () {
      final resolver = MirrorResolver(autoFallback: false);
      resolver.resolve('https://medium.com/@writer/a-post-abc123');
      expect(resolver.nextFallback(), isNull);
    });

    test('recognises a mirror URL and maps it back to the original', () {
      final resolver = MirrorResolver();
      final source = resolver.sourceForUrl(
        'https://freedium-mirror.cfd/some-slug-abc123',
      );
      expect(source?.id, 'freedium');
      final self = resolver.resolve(
        'https://freedium-mirror.cfd/some-slug-abc123',
      );
      expect(self, 'https://freedium-mirror.cfd/some-slug-abc123');
    });

    test('reportFailure degrades then marks a mirror down and fires persistence callback', () {
      var persistedCount = 0;
      final resolver = MirrorResolver(
        onHealthChanged: (_) => persistedCount++,
      );
      resolver.reportFailure(
        'freedium',
        'Timed out',
        ErrorCode.networkTimeout,
      );
      expect(resolver.healthFor('freedium').status, MirrorStatus.degraded);
      expect(
        resolver.healthFor('freedium').lastErrorCode,
        ErrorCode.networkTimeout,
      );

      resolver.reportFailure('freedium');
      resolver.reportFailure('freedium');
      expect(resolver.healthFor('freedium').status, MirrorStatus.down);

      resolver.reportSuccessWithLatency('freedium', 120);
      expect(resolver.healthFor('freedium').status, MirrorStatus.healthy);
      expect(resolver.healthFor('freedium').latencyMs, 120);
      expect(resolver.healthFor('freedium').lastErrorCode, isNull);
      expect(persistedCount, 4);
    });

    test('MirrorHealthEntity effectiveStatus expires to unknown after 10 minutes', () {
      final old = MirrorHealthEntity(
        mirrorId: 'freedium',
        status: MirrorStatus.healthy,
        lastSuccessAt: DateTime.now().toUtc().subtract(const Duration(minutes: 11)),
      );
      expect(old.effectiveStatus(), MirrorStatus.unknown);

      final fresh = MirrorHealthEntity(
        mirrorId: 'freedium',
        status: MirrorStatus.healthy,
        lastSuccessAt: DateTime.now().toUtc().subtract(const Duration(minutes: 2)),
      );
      expect(fresh.effectiveStatus(), MirrorStatus.healthy);
    });

    test('unknown mirrors report an unknown status', () {
      final resolver = MirrorResolver();
      expect(resolver.healthFor('nope').status, MirrorStatus.unknown);
      expect(resolver.health.length, resolver.sources.length);
    });
  });
}
