import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/news_entity.dart';
import '../use_cases/fetch_news_use_case.dart';

abstract interface class NewsRepository {
  Future<Either<Failure, List<NewsEntity>>> fetchNews(
    FetchNewsUseCaseParams params,
  );
}
