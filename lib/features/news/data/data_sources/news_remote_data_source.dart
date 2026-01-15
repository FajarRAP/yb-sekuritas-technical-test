import 'package:dio/dio.dart';

import '../../../../common/constants/app_configs.dart';
import '../../../../core/network/dio_handler_mixin.dart';
import '../../../../core/utils/typedefs.dart';
import '../../domain/entities/news_entity.dart';
import '../../domain/use_cases/fetch_news_use_case.dart';
import '../models/news_model.dart';

abstract interface class NewsRemoteDataSource {
  Future<List<NewsEntity>> fetchNews(FetchNewsUseCaseParams params);
}

class NewsRemoteDataSourceImpl
    with DioHandlerMixin
    implements NewsRemoteDataSource {
  const NewsRemoteDataSourceImpl({required this.dio});

  final Dio dio;

  @override
  Future<List<NewsEntity>> fetchNews(FetchNewsUseCaseParams params) async {
    return await handleDioRequest(() async {
      final response = await dio.get(
        '/top-headlines',
        queryParameters: {
          'q': params.search.query,
          'category': params.category,
          'page': params.paginate.page,
          'pageSize': params.paginate.limit,
          'country': params.countryCode,
        },
        options: Options(headers: {'x-api-key': AppConfigs.newsApiKey}),
      );

      final contents = ListJsonMap.from(response.data['articles']);

      return contents.map((e) => NewsModel.fromJson(e).toEntity()).toList();
    });
  }
}
