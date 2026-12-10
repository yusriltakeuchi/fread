import 'dart:convert';
import 'dart:io';

import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/networks/api_client.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/core/utils/hash_utils.dart';
import 'package:fread/core/utils/log_utils.dart';
import 'package:fread/core/utils/worker_pool.dart';
import 'package:fread/domain/entities/article/article_entities.dart';
import 'package:fread/domain/entities/feed/feed_entities.dart';
import 'package:fread/domain/entities/library/download_models.dart';
import 'package:fread/domain/entities/library/library_entities.dart';
import 'package:path_provider/path_provider.dart';

/// File-backed article store plus the feed snapshot.
class ArticleFileStore {
  ArticleFileStore({required ApiClient apiClient}) : _api = apiClient;

  final ApiClient _api;

  Directory? _root;

  Future<Directory> _ensureRoot() async {
    final cached = _root;
    if (cached != null) return cached;
    final support = await getApplicationSupportDirectory();
    final root = Directory('${support.path}/fread');
    await root.create(recursive: true);
    await Directory('${root.path}/articles').create(recursive: true);
    await Directory('${root.path}/library').create(recursive: true);
    _root = root;
    return root;
  }

  Future<Directory> get root async => _ensureRoot();

  Future<Directory> articleDirectory(String canonicalUrl) async {
    final root = await _ensureRoot();
    final key = HashUtils.articleKey(canonicalUrl);
    final dir = Directory('${root.path}/articles/$key');
    await dir.create(recursive: true);
    return dir;
  }

  Future<Directory?> findArticleDirectory(String slug) async {
    final root = await _ensureRoot();
    final folder = Directory('${root.path}/articles');
    if (!await folder.exists()) return null;
    await for (final entry in folder.list()) {
      if (entry is! Directory) continue;
      final file = File('${entry.path}/article.json');
      if (!await file.exists()) continue;
      try {
        final map = jsonDecode(await file.readAsString());
        if (map is Map && '${map['slug']}' == slug) return entry;
      } catch (_) {
        continue;
      }
    }
    return null;
  }

  Future<ArticleEntity?> readOfflineByUrl(String canonicalUrl) async {
    final root = await _ensureRoot();
    final key = HashUtils.articleKey(canonicalUrl);
    return _readArticleFile(File('${root.path}/articles/$key/article.json'));
  }

  Future<ArticleEntity?> readOfflineBySlug(String slug) async {
    final dir = await findArticleDirectory(slug);
    if (dir == null) return null;
    return _readArticleFile(File('${dir.path}/article.json'));
  }

  Future<ArticleEntity?> _readArticleFile(File file) async {
    if (!await file.exists()) return null;
    try {
      final map = jsonDecode(await file.readAsString());
      if (map is! Map) return null;
      return ArticleEntity.fromJson(map.map((k, v) => MapEntry('$k', v)));
    } catch (error) {
      AppLog.w('Could not read offline article at ${file.path}', error);
      return null;
    }
  }

  Future<OfflineDownloadResult> download(
    ArticleEntity article, {
    void Function(OfflineProgress)? onProgress,
    CancellationToken? cancel,
  }) async {
    final canonical = article.url.isNotEmpty
        ? article.url
        : article.freediumUrl;
    final dir = await articleDirectory(canonical);
    final imageDir = Directory('${dir.path}/images');
    await imageDir.create(recursive: true);

    final updatedImages = <ArticleImageEntity>[];
    var downloaded = 0;
    var failed = 0;
    final total = article.images.length;

    await runWorkerPool(
      items: article.images.asMap().entries.toList(),
      workers: Endpoint.imageWorkers,
      cancel: cancel,
      task: (entry) async {
        cancel?.throwIfCancelled();
        final index = entry.key;
        final image = entry.value;
        final local = await _downloadImage(image, imageDir, index, cancel);
        if (local == null) {
          failed++;
          updatedImages.add(image);
        } else {
          downloaded++;
          updatedImages.add(image.copyWith(localPath: 'images/$local'));
        }
        onProgress?.call(
          OfflineProgress(
            done: downloaded + failed,
            total: total,
            currentUrl: image.url,
          ),
        );
      },
    );

    final ordered = updatedImages.isEmpty
        ? article.images
        : _restoreOrder(article.images, updatedImages);

    final stored = article.copyWith(
      images: ordered,
      fetchedAt: DateTime.now().toUtc(),
    );
    final json = stored.toJson();
    json['partial'] = failed > 0;
    await _writeAtomic(File('${dir.path}/article.json'), jsonEncode(json));
    await _writeAtomic(File('${dir.path}/body.html'), stored.html);
    await _writeAtomic(File('${dir.path}/body.md'), stored.markdown);

    final size = await _directorySize(dir);
    final offline = OfflineArticleEntity(
      slug: stored.slug,
      title: stored.title,
      canonicalUrl: canonical,
      directory: dir.path,
      savedAt: DateTime.now().toUtc(),
      updatedAt: stored.updatedAt,
      imageCount: downloaded,
      sizeBytes: size,
      mirrorId: stored.mirrorId,
      partial: failed > 0,
      contentHash: stored.contentHash,
    );
    await _writeLibraryIndex();
    return OfflineDownloadResult(
      article: offline,
      downloadedImages: downloaded,
      failedImages: failed,
    );
  }

  List<ArticleImageEntity> _restoreOrder(
    List<ArticleImageEntity> original,
    List<ArticleImageEntity> updated,
  ) {
    final byUrl = {for (final image in updated) image.url: image};
    return original.map((image) => byUrl[image.url] ?? image).toList();
  }

  Future<String?> _downloadImage(
    ArticleImageEntity image,
    Directory dir,
    int index,
    CancellationToken? cancel,
  ) async {
    final uri = Uri.tryParse(image.url);
    if (uri == null || uri.host.isEmpty) return null;
    var extension = uri.path.contains('.')
        ? uri.path.substring(uri.path.lastIndexOf('.'))
        : '.jpg';
    if (extension.length > 6) extension = '.jpg';
    final stem = slugifyFileName(
      uri.pathSegments.isEmpty ? 'image' : uri.pathSegments.last,
    );
    final name = '${index.toString().padLeft(3, '0')}-$stem$extension';
    final file = File('${dir.path}/$name');

    if (await file.exists() && await file.length() > 0) return name;

    cancel?.throwIfCancelled();
    final result = await _api.getBytes(image.url);
    final bytes = result.fold((_) => null, (value) => value);
    if (bytes == null || bytes.length > Endpoint.maxImageBytes) return null;
    await _writeAtomicBytes(file, bytes);
    return name;
  }

  Future<void> _writeAtomic(File file, String content) =>
      _writeAtomicBytes(file, utf8.encode(content));

  Future<void> _writeAtomicBytes(File file, List<int> bytes) async {
    final temp = File('${file.path}.tmp');
    await temp.writeAsBytes(bytes, flush: true);
    await temp.rename(file.path);
  }

  Future<int> _directorySize(Directory dir) async {
    var total = 0;
    await for (final entity in dir.list(recursive: true)) {
      if (entity is File) {
        try {
          total += await entity.length();
        } catch (_) {
          // Ignore files that vanish while measuring.
        }
      }
    }
    return total;
  }

  Future<List<OfflineArticleEntity>> listOffline() async {
    final root = await _ensureRoot();
    final folder = Directory('${root.path}/articles');
    if (!await folder.exists()) return const [];
    final result = <OfflineArticleEntity>[];

    await for (final entry in folder.list()) {
      if (entry is! Directory) continue;
      final articleFile = File('${entry.path}/article.json');
      if (!await articleFile.exists()) continue;
      try {
        final map = jsonDecode(await articleFile.readAsString());
        if (map is! Map) continue;
        final article = ArticleEntity.fromJson(
          map.map((k, v) => MapEntry('$k', v)),
        );
        final images = Directory('${entry.path}/images');
        var imageCount = 0;
        if (await images.exists()) {
          imageCount = await images.list().where((e) => e is File).length;
        }
        result.add(
          OfflineArticleEntity(
            slug: article.slug,
            title: article.title,
            canonicalUrl: article.url.isNotEmpty
                ? article.url
                : article.freediumUrl,
            directory: entry.path,
            savedAt: article.fetchedAt,
            updatedAt: article.updatedAt,
            imageCount: imageCount,
            sizeBytes: await _directorySize(entry),
            mirrorId: article.mirrorId,
            partial: map['partial'] == true,
            contentHash: article.contentHash,
          ),
        );
      } catch (error) {
        AppLog.w('Skipping unreadable offline article ${entry.path}', error);
      }
    }
    result.sort((a, b) => b.savedAt.compareTo(a.savedAt));
    return result;
  }

  Future<void> deleteOffline(String slug) async {
    final dir = await findArticleDirectory(slug);
    if (dir != null) await dir.delete(recursive: true);
    await _writeLibraryIndex();
  }

  Future<void> deleteAllOffline() async {
    final root = await _ensureRoot();
    final folder = Directory('${root.path}/articles');
    if (await folder.exists()) await folder.delete(recursive: true);
    await folder.create(recursive: true);
    await _writeLibraryIndex();
  }

  Future<void> deleteNonFavorites(Set<String> favoriteSlugs) async {
    final offline = await listOffline();
    for (final item in offline) {
      if (!favoriteSlugs.contains(item.slug)) {
        await Directory(item.directory).delete(recursive: true);
      }
    }
    await _writeLibraryIndex();
  }

  Future<int> totalOfflineBytes() async {
    final items = await listOffline();
    var total = 0;
    for (final item in items) {
      total += item.sizeBytes;
    }
    return total;
  }

  Future<void> _writeLibraryIndex() async {
    try {
      final offline = await listOffline();
      final root = await _ensureRoot();
      await _writeAtomic(
        File('${root.path}/library/offline.json'),
        jsonEncode(offline.map((e) => e.toJson()).toList()),
      );
    } catch (error) {
      AppLog.w('Could not write offline index', error);
    }
  }

  // -- feed snapshot ---------------------------------------------------
  Future<FeedSnapshotEntity?> readFeedSnapshot() async {
    final root = await _ensureRoot();
    final file = File('${root.path}/feed_snapshot.json');
    if (!await file.exists()) return null;
    try {
      final map = jsonDecode(await file.readAsString());
      if (map is! Map) return null;
      return FeedSnapshotEntity.fromJson(map.map((k, v) => MapEntry('$k', v)));
    } catch (error) {
      AppLog.w('Corrupt feed snapshot', error);
      return null;
    }
  }

  Future<void> writeFeedSnapshot(FeedSnapshotEntity snapshot) async {
    final root = await _ensureRoot();
    await _writeAtomic(
      File('${root.path}/feed_snapshot.json'),
      jsonEncode(snapshot.toJson()),
    );
  }

  Future<void> clearFeedSnapshot() async {
    final root = await _ensureRoot();
    final file = File('${root.path}/feed_snapshot.json');
    if (await file.exists()) await file.delete();
  }

  Future<int> feedSnapshotBytes() async {
    final root = await _ensureRoot();
    final file = File('${root.path}/feed_snapshot.json');
    return await file.exists() ? file.length() : 0;
  }

  /// Absolute path for a stored image.
  Future<String?> absoluteImagePath(
    OfflineArticleEntity article,
    ArticleImageEntity image,
  ) async {
    final local = image.localPath;
    if (local == null || local.isEmpty) return null;
    final file = File('${article.directory}/$local');
    return await file.exists() ? file.path : null;
  }
}
