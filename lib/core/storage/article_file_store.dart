import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:dio/dio.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/networks/api_client.dart';
import 'package:fread/core/parsing/markdown_image_splicer.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/core/parsing/url_normalizer.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/core/utils/hash_utils.dart';
import 'package:fread/core/utils/log_utils.dart';
import 'package:fread/core/utils/worker_pool.dart';
import 'package:fread/domain/entities/article/article_entities.dart';
import 'package:fread/domain/entities/feed/feed_entities.dart';
import 'package:fread/domain/entities/library/download_models.dart';
import 'package:fread/domain/entities/library/library_entities.dart';
import 'package:path_provider/path_provider.dart';

const Set<String> _allowedImageExtensions = {
  '.jpg',
  '.jpeg',
  '.png',
  '.gif',
  '.webp',
  '.avif',
  '.svg',
};

int _tempWriteCounter = 0;

/// File-backed article store plus the feed snapshot.
class ArticleFileStore {
  ArticleFileStore({required ApiClient apiClient, Directory? rootOverride})
    : _api = apiClient,
      _root = rootOverride;

  final ApiClient _api;

  Directory? _root;

  Future<Directory> _ensureRoot() async {
    final cached = _root;
    if (cached != null) {
      await Directory('${cached.path}/articles').create(recursive: true);
      await Directory('${cached.path}/library').create(recursive: true);
      return cached;
    }
    final support = await getApplicationSupportDirectory();
    final root = Directory('${support.path}/fread');
    await root.create(recursive: true);
    await Directory('${root.path}/articles').create(recursive: true);
    await Directory('${root.path}/library').create(recursive: true);
    _root = root;
    return root;
  }

  Future<Directory> get root async => _ensureRoot();

  String _canonicalKeySource(String raw) {
    final canonical = UrlNormalizer.canonicalize(raw);
    return canonical.isNotEmpty ? canonical : raw.trim();
  }

  Future<Directory> articleDirectory(String rawUrl) async {
    final root = await _ensureRoot();
    final key = HashUtils.articleKey(_canonicalKeySource(rawUrl));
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

  Future<ArticleEntity?> readOfflineByUrl(String rawUrl) async {
    final root = await _ensureRoot();
    final key = HashUtils.articleKey(_canonicalKeySource(rawUrl));
    final dir = Directory('${root.path}/articles/$key');
    return _readArticleFile(dir);
  }

  Future<ArticleEntity?> readOfflineBySlug(String slug) async {
    final dir = await findArticleDirectory(slug);
    if (dir == null) return null;
    return _readArticleFile(dir);
  }

  Future<ArticleEntity?> _readArticleFile(Directory dir) async {
    final file = File('${dir.path}/article.json');
    if (!await file.exists()) return null;
    try {
      final map = jsonDecode(await file.readAsString());
      if (map is! Map) return null;
      final parsed = ArticleEntity.fromJson(
        map.map((k, v) => MapEntry('$k', v)),
      );
      // Resolve relative `images/...` paths to absolute on-disk paths so the
      // reader & gallery can display them directly without network access.
      final resolvedImages = <ArticleImageEntity>[];
      for (final image in parsed.images) {
        final local = image.localPath;
        if (local == null || local.isEmpty) {
          resolvedImages.add(image);
          continue;
        }
        final abs = local.startsWith('/') ? local : '${dir.path}/$local';
        if (await File(abs).exists()) {
          resolvedImages.add(image.copyWith(localPath: abs));
        } else {
          resolvedImages.add(image.copyWith(localPath: null));
        }
      }
      return parsed.copyWith(images: resolvedImages);
    } catch (error) {
      AppLog.w('Could not read offline article at ${file.path}', error);
      return null;
    }
  }

  Future<OfflineArticleEntity?> getOfflineMeta({
    String? canonicalUrl,
    String? slug,
  }) async {
    final items = await listOffline();
    final normalizedUrl = canonicalUrl == null
        ? ''
        : _canonicalKeySource(canonicalUrl);
    for (final item in items) {
      if (slug != null && slug.isNotEmpty && item.slug == slug) return item;
      if (normalizedUrl.isNotEmpty &&
          _canonicalKeySource(item.canonicalUrl) == normalizedUrl) {
        return item;
      }
    }
    return null;
  }

  Future<void> touchOpened(String slug) async {
    final dir = await findArticleDirectory(slug);
    if (dir == null) return;
    final file = File('${dir.path}/article.json');
    if (!await file.exists()) return;
    try {
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is! Map) return;
      final map = decoded.map((k, v) => MapEntry('$k', v));
      map['last_opened_at'] = DateTime.now().toUtc().toIso8601String();
      await _writeAtomic(file, jsonEncode(map));
    } catch (error) {
      AppLog.w('Could not update lastOpenedAt for $slug', error);
    }
  }

  Future<OfflineDownloadResult> download(
    ArticleEntity article, {
    bool fullSizeImages = false,
    void Function(OfflineProgress)? onProgress,
    CancellationToken? cancel,
  }) async {
    final rawTarget = article.url.isNotEmpty
        ? article.url
        : article.freediumUrl;
    final canonical = _canonicalKeySource(rawTarget);
    final dir = await articleDirectory(canonical);
    final imageDir = Directory('${dir.path}/images');
    await imageDir.create(recursive: true);

    final updatedImages = <ArticleImageEntity>[];
    var downloaded = 0;
    var failed = 0;
    final total = article.images.length;
    final throttler = ProgressThrottler();

    await runWorkerPool(
      items: article.images.asMap().entries.toList(),
      workers: Endpoint.imageWorkers,
      cancel: cancel,
      task: (entry) async {
        cancel?.throwIfCancelled();
        final index = entry.key;
        final image = entry.value;
        final local = await _downloadImage(
          image,
          imageDir,
          index,
          fullSize: fullSizeImages,
          cancel: cancel,
        );
        if (local == null) {
          failed++;
          updatedImages.add(image);
        } else {
          downloaded++;
          updatedImages.add(image.copyWith(localPath: 'images/$local'));
        }
        final done = downloaded + failed;
        if (throttler.shouldEmit(force: done >= total)) {
          onProgress?.call(
            OfflineProgress(done: done, total: total, currentUrl: image.url),
          );
        }
      },
    );

    cancel?.throwIfCancelled();

    final ordered = updatedImages.isEmpty
        ? article.images
        : _restoreOrder(article.images, updatedImages);

    final now = DateTime.now().toUtc();
    final stored = article.copyWith(images: ordered, fetchedAt: now);

    // Map remote image URLs -> relative local paths for portable body.md/html.
    final localUrlMap = <String, String>{};
    for (final img in ordered) {
      final local = img.localPath;
      if (local != null && local.isNotEmpty) {
        localUrlMap[img.url] = local;
      }
    }

    final splicedMarkdown = await _spliceMarkdown(stored, localUrlMap);
    var offlineHtml = stored.html;
    for (final entry in localUrlMap.entries) {
      offlineHtml = offlineHtml.replaceAll(entry.key, entry.value);
    }

    final json = stored.toJson();
    json['schema'] = 1;
    json['partial'] = failed > 0;
    json['last_opened_at'] = now.toIso8601String();
    await _writeAtomic(File('${dir.path}/article.json'), jsonEncode(json));
    await _writeAtomic(File('${dir.path}/body.html'), offlineHtml);
    await _writeAtomic(File('${dir.path}/body.md'), splicedMarkdown);

    final size = await _directorySize(dir);
    final offline = OfflineArticleEntity(
      slug: stored.slug,
      title: stored.title,
      canonicalUrl: canonical,
      directory: dir.path,
      savedAt: now,
      updatedAt: stored.updatedAt,
      lastOpenedAt: now,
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

  Future<String> _spliceMarkdown(
    ArticleEntity article,
    Map<String, String> urlMap,
  ) async {
    final raw = article.markdown;
    final imgData = article.images
        .map(
          (i) => (
            url: i.url,
            alt: i.alt,
            caption: i.caption,
            anchor: i.anchor,
          ),
        )
        .toList();
    if (raw.length > 100 * 1024) {
      return Isolate.run(
        () => markdownWithImages(markdown: raw, images: imgData, urlMap: urlMap),
      );
    }
    return markdownWithImages(markdown: raw, images: imgData, urlMap: urlMap);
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
    int index, {
    required bool fullSize,
    CancellationToken? cancel,
  }) async {
    final targetUrl = fullSize && image.fullUrl.isNotEmpty
        ? image.fullUrl
        : image.url;
    final uri = Uri.tryParse(targetUrl);
    if (uri == null || uri.host.isEmpty) return null;

    final rawSegment = uri.pathSegments.isEmpty
        ? 'image'
        : uri.pathSegments.last;
    final dotIndex = rawSegment.lastIndexOf('.');
    var extension = '.jpg';
    var baseName = rawSegment;
    if (dotIndex > 0) {
      final candidateExt = rawSegment.substring(dotIndex).toLowerCase();
      if (_allowedImageExtensions.contains(candidateExt)) {
        extension = candidateExt;
        baseName = rawSegment.substring(0, dotIndex);
      }
    }
    final stem = slugifyFileName(baseName, maxLength: 48);
    final name = '${index.toString().padLeft(3, '0')}-$stem$extension';
    final file = File('${dir.path}/$name');

    if (await file.exists() && await file.length() > 0) return name;

    cancel?.throwIfCancelled();
    final dioCancel = CancelToken();
    cancel?.addListener(dioCancel.cancel);
    final result = await _api.getBytes(targetUrl, cancelToken: dioCancel);
    final bytes = result.fold((_) => null, (value) => value);
    if (bytes == null || bytes.length > Endpoint.maxImageBytes) return null;
    await _writeAtomicBytes(file, bytes);
    return name;
  }

  Future<void> _writeAtomic(File file, String content) =>
      _writeAtomicBytes(file, utf8.encode(content));

  Future<void> _writeAtomicBytes(File file, List<int> bytes) async {
    final suffix = '${DateTime.now().microsecondsSinceEpoch}_${++_tempWriteCounter}';
    final temp = File('${file.path}.$suffix.tmp');
    try {
      await temp.writeAsBytes(bytes, flush: true);
      await temp.rename(file.path);
    } catch (_) {
      if (await temp.exists()) {
        try {
          await temp.delete();
        } catch (_) {}
      }
      rethrow;
    }
  }

  Future<int> _directorySize(Directory dir) async {
    var total = 0;
    if (!await dir.exists()) return 0;
    await for (final entity in dir.list(recursive: true)) {
      if (entity is File) {
        try {
          total += await entity.length();
        } catch (_) {}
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
        final lastOpenedRaw = map['last_opened_at'];
        final lastOpened = lastOpenedRaw is String
            ? DateTime.tryParse(lastOpenedRaw)?.toUtc()
            : null;
        result.add(
          OfflineArticleEntity(
            slug: article.slug,
            title: article.title,
            canonicalUrl: _canonicalKeySource(
              article.url.isNotEmpty ? article.url : article.freediumUrl,
            ),
            directory: entry.path,
            savedAt: article.fetchedAt,
            updatedAt: article.updatedAt,
            lastOpenedAt: lastOpened ?? article.fetchedAt,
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

  Future<({int articlesBytes, int imagesBytes})> offlineBytesBreakdown() async {
    final root = await _ensureRoot();
    final folder = Directory('${root.path}/articles');
    if (!await folder.exists()) return (articlesBytes: 0, imagesBytes: 0);
    var articlesBytes = 0;
    var imagesBytes = 0;
    await for (final entry in folder.list()) {
      if (entry is! Directory) continue;
      final imgBytes = await _directorySize(Directory('${entry.path}/images'));
      final total = await _directorySize(entry);
      imagesBytes += imgBytes;
      articlesBytes += (total - imgBytes).clamp(0, total);
    }
    return (articlesBytes: articlesBytes, imagesBytes: imagesBytes);
  }

  /// Evicts least-recently-opened non-favorite offline copies until total
  /// offline + corpus + feed bytes fits within [budgetBytes]. Favorites are
  /// NEVER automatically evicted (`ARCHITECTURE.md §8`, `FEATURES.md §15`).
  Future<int> evictToBudget({
    required int budgetBytes,
    required Set<String> favoriteSlugs,
    int additionalUsedBytes = 0,
  }) async {
    final items = await listOffline();
    var total =
        additionalUsedBytes +
        items.fold<int>(0, (sum, item) => sum + item.sizeBytes);
    if (total <= budgetBytes) return 0;

    final evictable =
        items.where((item) => !favoriteSlugs.contains(item.slug)).toList()
          ..sort((a, b) {
            final aTime = a.lastOpenedAt ?? a.savedAt;
            final bTime = b.lastOpenedAt ?? b.savedAt;
            return aTime.compareTo(bTime);
          });

    var evicted = 0;
    for (final item in evictable) {
      if (total <= budgetBytes) break;
      final dir = Directory(item.directory);
      if (await dir.exists()) {
        await dir.delete(recursive: true);
      }
      total -= item.sizeBytes;
      evicted++;
    }
    if (evicted > 0) {
      await _writeLibraryIndex();
    }
    return evicted;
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
        final dir = Directory(item.directory);
        if (await dir.exists()) await dir.delete(recursive: true);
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
    final json = snapshot.toJson();
    json['schema'] = 1;
    await _writeAtomic(
      File('${root.path}/feed_snapshot.json'),
      jsonEncode(json),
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
    final path = local.startsWith('/') ? local : '${article.directory}/$local';
    final file = File(path);
    return await file.exists() ? file.path : null;
  }
}
