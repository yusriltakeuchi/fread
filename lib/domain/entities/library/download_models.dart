import 'package:fread/domain/entities/library/library_entities.dart';

class OfflineProgress {
  const OfflineProgress({
    required this.done,
    required this.total,
    this.currentUrl,
  });

  final int done;
  final int total;
  final String? currentUrl;

  double get fraction => total <= 0 ? 0 : (done / total).clamp(0, 1);
}

class OfflineDownloadResult {
  const OfflineDownloadResult({
    required this.article,
    required this.downloadedImages,
    required this.failedImages,
  });

  final OfflineArticleEntity article;
  final int downloadedImages;
  final int failedImages;

  bool get isPartial => failedImages > 0;
}

class StorageStats {
  const StorageStats({
    this.offlineArticleCount = 0,
    this.nonFavoriteCount = 0,
    this.nonFavoriteBytes = 0,
    this.articlesBytes = 0,
    this.imagesBytes = 0,
    this.corpusBytes = 0,
    this.corpusFiles = 0,
    this.feedSnapshotBytes = 0,
  });

  final int offlineArticleCount;
  final int nonFavoriteCount;
  final int nonFavoriteBytes;
  final int articlesBytes;
  final int imagesBytes;
  final int corpusBytes;
  final int corpusFiles;
  final int feedSnapshotBytes;

  int get offlineBytes => articlesBytes + imagesBytes;

  int get totalBytes => offlineBytes + corpusBytes + feedSnapshotBytes;
}
