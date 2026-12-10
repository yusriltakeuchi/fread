import 'package:dio/dio.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/networks/api_client.dart';
import 'package:fread/core/networks/result_handler.dart';

class ArticleRemoteDataSource {
  ArticleRemoteDataSource({required this._api});

  final ApiClient _api;

  FutureResult<String> fetchHtml(String url, {CancelToken? cancelToken}) =>
      _api.getText(
        url,
        timeout: Endpoint.receiveTimeout,
        cancelToken: cancelToken,
      );

  FutureResult<String> fetchMediumFeed(
    String feedUrl, {
    CancelToken? cancelToken,
  }) => _api.getText(
    feedUrl,
    timeout: const Duration(seconds: 3),
    cancelToken: cancelToken,
  );
}
