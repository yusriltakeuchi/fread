import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/enums/app_enums.dart';

class ArticlePageArgs {
  const ArticlePageArgs({
    required this.target,
    this.card,
    this.offlineOnly = false,
    this.mirrorId,
    this.source = ArticleSource.unknown,
    this.resumeProgress,
    this.autoDownload = false,
  });

  final String target;
  final ArticleCardEntity? card;
  final bool offlineOnly;
  final String? mirrorId;
  final ArticleSource source;
  final double? resumeProgress;
  final bool autoDownload;
}

class WebFallbackPageArgs {
  const WebFallbackPageArgs({required this.url, this.title});

  final String url;
  final String? title;
}

class InAppBrowserPageArgs {
  const InAppBrowserPageArgs({
    required this.url,
    this.title,
    this.interceptMediumArticles = true,
  });

  final String url;
  final String? title;
  final bool interceptMediumArticles;
}

class ImageGalleryPageArgs {
  const ImageGalleryPageArgs({
    required this.images,
    this.initialIndex = 0,
    this.baseUrl,
  });

  final List<GalleryImage> images;
  final int initialIndex;
  final String? baseUrl;
}

class GalleryImage {
  const GalleryImage({required this.url, this.localPath, this.caption});

  final String url;
  final String? localPath;
  final String? caption;
}

class CorpusLatestPageArgs {
  const CorpusLatestPageArgs({this.days = 7, this.limit = 40});

  final int days;
  final int limit;
}
