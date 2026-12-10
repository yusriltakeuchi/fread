import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/networks/api_client.dart';
import 'package:fread/core/networks/result_handler.dart';

class FeedRemoteDataSource {
  FeedRemoteDataSource({required this._api, String? baseUrl})
    : _baseUrl = (baseUrl ?? Endpoint.mirrorBase).replaceAll(
        RegExp(r'/+$'),
        '',
      );

  final ApiClient _api;
  final String _baseUrl;

  FutureResult<String> fetchHome() => _api.getText('$_baseUrl/');

  FutureResult<String> fetchRss() => _api.getText(
    '$_baseUrl${Endpoint.rssPath}',
    timeout: const Duration(seconds: 20),
  );
}
