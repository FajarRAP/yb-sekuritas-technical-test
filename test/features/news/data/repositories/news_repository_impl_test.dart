import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:yb_sekuritas_technical_test/features/news/data/repositories/news_repository_impl.dart';

import '../../../../mocks/mocks.dart';
import '../../../../test_data/news_test_data.dart';
import '../../../../test_data/test_data.dart';

void main() {
  late NewsRepositoryImpl newsRepositoryImpl;
  late MockNewsRemoteDataSource mockNewsRemoteDataSource;

  setUp(() {
    mockNewsRemoteDataSource = MockNewsRemoteDataSource();
    newsRepositoryImpl = NewsRepositoryImpl(
      newsRemoteDataSource: mockNewsRemoteDataSource,
    );
  });

  group('fetch news repository test', () {
    const params = tFetchNewsUseCaseParams;
    final resultMatcher = tFetchNewsSuccess;

    test(
      'should return Right(List<NewsEntity>) when remote call is successful',
      () async {
        // arrange
        when(
          () => mockNewsRemoteDataSource.fetchNews(params),
        ).thenAnswer((_) async => resultMatcher);

        // act
        final result = await newsRepositoryImpl.fetchNews(params);

        // assert
        expect(result, Right(resultMatcher));
        verify(() => mockNewsRemoteDataSource.fetchNews(params));
      },
    );

    test(
      'should return Left(Failure) when data source throws InternalException',
      () async {
        // arrange
        when(
          () => mockNewsRemoteDataSource.fetchNews(params),
        ).thenThrow(tInternalException);

        // act
        final result = await newsRepositoryImpl.fetchNews(params);

        // assert
        expect(result, const Left(tFailure));
        verify(() => mockNewsRemoteDataSource.fetchNews(params));
      },
    );
  });
}
