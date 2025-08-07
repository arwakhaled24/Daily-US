import '../datasource/remote_data_source.dart';
import '../model/news_model.dart';

class HeadlinesRepo  {
  final HeadlinesRemoteDataSource remoteDataSource;

  HeadlinesRepo(this.remoteDataSource);

  Future<List<Article>> getHeadlines() async {
    final remoteArticles = await remoteDataSource.fetchTopHeadlines();
    return remoteArticles;
  }

}