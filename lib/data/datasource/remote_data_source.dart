import 'package:dio/dio.dart';
import '../model/news_model.dart';

final String _apiKey = '75db466598114a3ba5b2afec9f2dee05';

class HeadlinesRemoteDataSource  {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'https://newsapi.org/v2/'));

  Future<List<Article>> fetchTopHeadlines() async {
    try {
      final response = await _dio.get(
        'top-headlines',
        queryParameters: {'country': 'us', 'apiKey': _apiKey});
      if (response.statusCode == 200) {
        return NewsResponse.fromJson(response.data).articles;
      } else {
        throw Exception('Failed to load news');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}
