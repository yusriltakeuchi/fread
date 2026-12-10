import 'package:dartz/dartz.dart';
import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/domain/entities/article/article_entities.dart';
import 'package:fread/domain/entities/library/download_models.dart';
import 'package:fread/domain/entities/library/library_entities.dart';

abstract interface class ArticleRepository {
  FutureResult<ArticleEntity> fetch({
    required String target,
    bool refresh = false,
    String? mirrorId,
    CancellationToken? cancel,
  });

  FutureResult<ArticleEntity?> readOffline(String target);

  FutureResult<OfflineArticleEntity?> getOfflineMeta(String target);

  Future<Either<Failure, OfflineDownloadResult>> downloadOffline({
    required ArticleEntity article,
    bool fullSizeImages = false,
    void Function(OfflineProgress)? onProgress,
    CancellationToken? cancel,
  });

  FutureResult<Unit> deleteOffline(String slug);
}
