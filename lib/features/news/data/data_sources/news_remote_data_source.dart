import '../../domain/entities/news_entity.dart';
import '../../domain/use_cases/fetch_news_use_case.dart';

abstract interface class NewsRemoteDataSource {
  Future<List<NewsEntity>> fetchNews(FetchNewsUseCaseParams params);
}
