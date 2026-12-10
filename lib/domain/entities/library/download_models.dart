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
