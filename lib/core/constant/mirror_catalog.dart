import 'package:fread/domain/entities/mirror/mirror_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';

/// The public mirror catalog (`FEATURES.md §4`).
/// `{original}` is URL-encoded; `{url}` is raw (archive-style).
abstract final class MirrorCatalog {
  static List<MirrorSourceEntity> defaults([String? primaryBase]) {
    final primary = (primaryBase ?? 'https://freedium-mirror.cfd').replaceAll(
      RegExp(r'/+$'),
      '',
    );
    return [
      MirrorSourceEntity(
        id: 'freedium',
        name: 'Freedium',
        displayUrl: Uri.parse(primary).host,
        urlTemplate: '$primary/{url}',
        aliases: const ['freedium', 'freedium-mirror', 'main'],
        kind: MirrorKind.native,
        order: 0,
      ),
      const MirrorSourceEntity(
        id: 'mirror',
        name: 'Freedium Web',
        displayUrl: 'freedium-mirror-web.vercel.app',
        urlTemplate:
            'https://freedium-mirror-web.vercel.app/read?url={original}',
        aliases: ['freedium-web', 'vercel', 'web'],
        kind: MirrorKind.web,
        order: 1,
      ),
      const MirrorSourceEntity(
        id: 'freedium-legacy',
        name: 'Freedium (backup)',
        displayUrl: 'freedium.cfd',
        urlTemplate: 'https://freedium.cfd/{url}',
        aliases: ['freedium-cfd', 'cfd', 'legacy'],
        kind: MirrorKind.native,
        order: 2,
      ),
      const MirrorSourceEntity(
        id: 'archive-ph',
        name: 'Archive.ph',
        displayUrl: 'archive.ph',
        urlTemplate: 'https://archive.ph/newest/{url}',
        aliases: ['archive', 'archiveph'],
        kind: MirrorKind.web,
        order: 3,
      ),
      const MirrorSourceEntity(
        id: 'archive-is',
        name: 'Archive.is',
        displayUrl: 'archive.is',
        urlTemplate: 'https://archive.is/newest/{url}',
        aliases: ['archiveis'],
        kind: MirrorKind.web,
        order: 4,
      ),
    ];
  }

  static MirrorSourceEntity? byId(
    List<MirrorSourceEntity> sources,
    String? id,
  ) {
    if (id == null || id.isEmpty) return null;
    for (final source in sources) {
      if (source.id == id || source.aliases.contains(id)) return source;
    }
    return null;
  }

  static String buildUrl(MirrorSourceEntity source, String target) {
    final encoded = Uri.encodeComponent(target);
    return source.urlTemplate
        .replaceAll('{original}', encoded)
        .replaceAll('{url}', target);
  }
}
