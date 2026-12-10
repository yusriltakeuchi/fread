import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/networks/api_client.dart';
import 'package:fread/core/networks/result_handler.dart';

class SitemapRemoteDataSource {
  SitemapRemoteDataSource({required this._api});

  final ApiClient _api;

  FutureResult<String> fetchIndex() => _api.getText(
    Endpoint.mediumSitemapIndex,
    timeout: Endpoint.corpusTimeout,
  );

  FutureResult<String> fetchDay(String url) =>
      _api.getText(url, timeout: Endpoint.corpusTimeout);
}
