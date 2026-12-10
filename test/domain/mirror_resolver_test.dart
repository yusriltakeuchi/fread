import 'package:flutter_test/flutter_test.dart';
import 'package:fread/core/constant/mirror_catalog.dart';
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

    test('preferred mirror is used first', () {
      final resolver = MirrorResolver()..setPreferred('freedium-cfd');
      final url = resolver.resolve('https://medium.com/@writer/a-post-abc123');
      expect(
        url,
        'https://freedium.cfd/https://medium.com/@writer/a-post-abc123',
      );
      expect(resolver.currentSourceId(), 'freedium-cfd');
    });

    test('a down mirror is skipped when others are available', () {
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

    test('resolveOn targets a specific mirror or returns null', () {
      final resolver = MirrorResolver();
      expect(
        resolver.resolveOn('archive-ph', 'https://medium.com/@writer/a-post'),
        contains('archive.ph/newest/'),
      );
      expect(resolver.resolveOn('missing', 'https://medium.com/x'), isNull);
    });

    test('nextFallback moves to another mirror and honours attempted', () {
      final resolver = MirrorResolver();
      resolver.resolve('https://medium.com/@writer/a-post-abc123');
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

    test('reportFailure degrades then marks a mirror down', () {
      final resolver = MirrorResolver();
      for (var i = 0; i < 3; i++) {
        resolver.reportFailure('freedium');
      }
      expect(resolver.healthFor('freedium').status, MirrorStatus.down);
      resolver.reportSuccessWithLatency('freedium', 120);
      expect(resolver.healthFor('freedium').status, MirrorStatus.healthy);
      expect(resolver.healthFor('freedium').latencyMs, 120);
    });

    test('unknown mirrors report an unknown status', () {
      final resolver = MirrorResolver();
      expect(resolver.healthFor('nope').status, MirrorStatus.unknown);
      expect(resolver.health.length, resolver.sources.length);
    });
  });
}
