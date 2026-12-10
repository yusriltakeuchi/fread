import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/domain/entities/search/search_entities.dart';

abstract interface class CorpusRepository {
  FutureResult<List<CorpusSitemapEntity>> index({bool refresh = false});

  FutureResult<List<CorpusHitEntity>> latest({
    DateTime? since,
    DateTime? until,
    int limit = 40,
    bool refresh = false,
    void Function(SearchProgressEntity)? onProgress,
    CancellationToken? cancel,
  });

  FutureResult<List<SearchResultEntity>> scan(
    SearchCriteriaEntity criteria, {
    bool refreshIndex = false,
    void Function(SearchProgressEntity)? onProgress,
    CancellationToken? cancel,
  });

  FutureResult<List<SearchResultEntity>> hydrate(
    List<CorpusHitEntity> hits, {
    String query = '',
    int limit = 15,
    void Function(SearchProgressEntity)? onProgress,
    CancellationToken? cancel,
  });
}
