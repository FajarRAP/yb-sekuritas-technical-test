import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/news_entity.dart';

abstract interface class NewsRepository {
  Future<Either<Failure, List<NewsEntity>>> fetchNews();
}
