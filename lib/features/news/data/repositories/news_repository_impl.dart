import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/utils/respository_handler_mixin.dart';
import '../../domain/entities/news_entity.dart';
import '../../domain/repositories/news_repository.dart';
import '../../domain/use_cases/fetch_news_use_case.dart';
import '../data_sources/news_remote_data_source.dart';

class NewsRepositoryImpl with RepositoryHandlerMixin implements NewsRepository {
  const NewsRepositoryImpl({required this.newsRemoteDataSource});

  final NewsRemoteDataSource newsRemoteDataSource;

  @override
  Future<Either<Failure, List<NewsEntity>>> fetchNews(
    FetchNewsUseCaseParams params,
  ) async {
    return await handleRepositoryRequest(() async {
      final result = await newsRemoteDataSource.fetchNews(params);

      return result;
    });
  }
}
