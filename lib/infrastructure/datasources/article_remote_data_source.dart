import 'package:fread/core/networks/api_client.dart';
import 'package:fread/core/networks/result_handler.dart';

class ArticleRemoteDataSource {
  ArticleRemoteDataSource({required this._api});

  final ApiClient _api;

  FutureResult<String> fetchHtml(String url) =>
      _api.getText(url, timeout: const Duration(seconds: 30));
}
