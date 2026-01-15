import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:yb_sekuritas_technical_test/core/errors/exceptions.dart';
import 'package:yb_sekuritas_technical_test/features/news/data/data_sources/news_remote_data_source.dart';

import '../../../../core/utils/fixture_reader.dart';
import '../../../../mocks/mocks.dart';
import '../../../../test_data/news_test_data.dart';
import '../../../../test_data/test_data.dart';

void main() {
  const fixtureReader = FixtureReader(domain: 'news');
  late NewsRemoteDataSource dataSource;
  late MockDio mockDio;

  setUp(() {
    mockDio = MockDio();
    dataSource = NewsRemoteDataSourceImpl(dio: mockDio);
  });

  group('fetch news remote data source test', () {
    const params = tFetchNewsUseCaseParams;
    final resultMatcher = tFetchNewsSuccess;

    test('should return List<NewsEntity> when request is success', () async {
      // arrange
      final jsonString = fixtureReader.dataSource('fetch_news.json');
      final json = jsonDecode(jsonString);
      when(
        () => mockDio.get(
          any(),
          queryParameters: any(named: 'queryParameters'),
          options: any(named: 'options'),
        ),
      ).thenAnswer((_) async => tDioResponse(json));

      // act
      final result = await dataSource.fetchNews(params);

      // assert
      expect(result, resultMatcher);
      verify(
        () => mockDio.get(
          '/top-headlines',
          queryParameters: {
            'q': params.search.query,
            'category': params.category,
            'page': params.paginate.page,
            'pageSize': params.paginate.limit,
            'country': params.countryCode,
          },
          options: any(named: 'options'),
        ),
      );
    });

    test(
      'should throw InternalException when an unexpected error occurs',
      () async {
        // arrange
        when(
          () => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
            options: any(named: 'options'),
          ),
        ).thenThrow(tInternalException);

        // act
        final result = dataSource.fetchNews(params);

        // assert
        await expectLater(result, throwsA(isA<InternalException>()));
      },
    );
  });
}
