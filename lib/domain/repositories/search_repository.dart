import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/domain/entities/search/search_entities.dart';

abstract interface class SearchRepository {
  FutureResult<List<SearchResultEntity>> quick(SearchCriteriaEntity criteria);

  FutureResult<List<SearchResultEntity>> deep(
    SearchCriteriaEntity criteria, {
    void Function(SearchProgressEntity)? onProgress,
    CancellationToken? cancel,
  });
}
