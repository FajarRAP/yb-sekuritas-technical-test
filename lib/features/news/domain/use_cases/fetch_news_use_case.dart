import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/usecase/use_case.dart';
import '../entities/news_entity.dart';
import '../repositories/news_repository.dart';

class FetchNewsUseCase
    implements UseCase<List<NewsEntity>, FetchNewsUseCaseParams> {
  const FetchNewsUseCase({required this.newsRepository});

  final NewsRepository newsRepository;

  @override
  Future<Either<Failure, List<NewsEntity>>> execute(
    FetchNewsUseCaseParams params,
  ) async {
    // TODO: implement execute
    throw UnimplementedError();
  }
}

class FetchNewsUseCaseParams extends Equatable {
  const FetchNewsUseCaseParams({
    required this.category,
    required this.search,
    required this.paginate,
  });

  final String category;
  final SearchParams search;
  final PaginateParams paginate;

  @override
  List<Object?> get props => [category, search, paginate];
}
