import 'package:fread/config/app_config.dart';
import 'package:fread/core/constant/mirror_catalog.dart';
import 'package:fread/domain/entities/mirror/mirror_entities.dart';

/// Endpoint constants. No URL is hardcoded in a widget or repository.
abstract final class Endpoint {
  static const String defaultMirrorBase = 'https://freedium-mirror.cfd';
  static const String mirrorBase = EnvConfig.mirrorBase;

  static const String rssPath = '/rss';
  static const String mediumSitemapIndex =
      'https://medium.com/sitemap/sitemap.xml';

  static const String userAgent =
      'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) '
      'AppleWebKit/537.36 (KHTML, like Gecko) '
      'Chrome/126.0 Safari/537.36';

  static const String acceptLanguage = 'en-US,en;q=0.9';
  static const String accept =
      'text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8';

  static const int feedPerPage = 20;
  static const int deepLimit = 60;
  static const int deepWorkers = 6;
  static const int corpusMaxResults = 4000;
  static const int corpusHydrateLimit = 15;
  static const int corpusWorkers = 4;
  static const int imageWorkers = 6;
  static const int corpusBatchSize = 2000;

  static const Duration feedMemoryTtl = Duration(seconds: 60);
  static const Duration feedDiskTtl = Duration(minutes: 15);
  static const Duration rssMemoryTtl = Duration(seconds: 120);
  static const int articleCacheSize = 128;

  static const Duration sitemapIndexMemoryTtl = Duration(hours: 1);
  static const Duration sitemapIndexTtl = Duration(hours: 12);
  static const Duration sitemapDayTtl = Duration(hours: 6);

  static const Duration connectTimeout = Duration(
    milliseconds: EnvConfig.connectTimeoutMs,
  );
  static const Duration receiveTimeout = Duration(
    milliseconds: EnvConfig.receiveTimeoutMs,
  );
  static const Duration corpusTimeout = Duration(
    milliseconds: EnvConfig.corpusTimeoutMs,
  );
  static const Duration probeTimeout = Duration(seconds: 8);

  static const int retryCount = 2;
  static const List<Duration> retryDelays = [
    Duration(milliseconds: 700),
    Duration(milliseconds: 1400),
  ];

  static const int maxImageBytes = 15 * 1024 * 1024;
  static const int maxUrlLength = 4096;

  static List<MirrorSourceEntity> get mirrorCatalog =>
      MirrorCatalog.defaults(mirrorBase);
}
