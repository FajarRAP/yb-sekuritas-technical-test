import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:yb_sekuritas_technical_test/features/auth/data/repositories/auth_repository_impl.dart';

import '../../../../mocks/mocks.dart';
import '../../../../test_data/auth_test_data.dart';
import '../../../../test_data/test_data.dart';

void main() {
  late AuthRepositoryImpl authRepositoryImpl;
  late MockAuthLocalDataSource mockAuthLocalDataSource;
  late MockAuthRemoteDataSource mockAuthRemoteDataSource;

  setUp(() {
    mockAuthLocalDataSource = MockAuthLocalDataSource();
    mockAuthRemoteDataSource = MockAuthRemoteDataSource();
    authRepositoryImpl = AuthRepositoryImpl(
      authLocalDataSource: mockAuthLocalDataSource,
      authRemoteDataSource: mockAuthRemoteDataSource,
    );
  });

  group('login repository test', () {
    const params = tLoginUseCaseParams;
    final resultMatcher = tLoginSuccess.user.toEntity();

    test(
      'should return Right(UserEntity) when remote call is successful',
      () async {
        // arrange
        when(
          () => mockAuthRemoteDataSource.login(params),
        ).thenAnswer((_) async => tLoginSuccess);
        when(
          () => mockAuthLocalDataSource.cacheTokens(
            accessToken: any(named: 'accessToken'),
            refreshToken: any(named: 'refreshToken'),
          ),
        ).thenAnswer((_) async => {});

        // act
        final result = await authRepositoryImpl.login(params);

        // assert
        expect(result, Right(resultMatcher));
        verify(() => mockAuthRemoteDataSource.login(params));
        verify(
          () => mockAuthLocalDataSource.cacheTokens(
            accessToken: tLoginSuccess.accessToken,
            refreshToken: tLoginSuccess.refreshToken,
          ),
        );
      },
    );

    test(
      'should return Left(Failure) when data source throws InternalException',
      () async {
        // arrange
        when(
          () => mockAuthRemoteDataSource.login(params),
        ).thenThrow(tInternalException);

        // act
        final result = await authRepositoryImpl.login(params);

        // assert
        expect(result, const Left(tFailure));
        verify(() => mockAuthRemoteDataSource.login(params));
        verifyNever(
          () => mockAuthLocalDataSource.cacheTokens(
            accessToken: any(named: 'accessToken'),
            refreshToken: any(named: 'refreshToken'),
          ),
        );
      },
    );
  });

  group('register repository test', () {
    const params = tRegisterUseCaseParams;
    const resultMatcher = tRegisterSuccess;

    test(
      'should return Right(String) when remote call is successful',
      () async {
        // arrange
        when(
          () => mockAuthRemoteDataSource.register(params),
        ).thenAnswer((_) async => tRegisterSuccess);

        // act
        final result = await authRepositoryImpl.register(params);

        // assert
        expect(result, const Right(resultMatcher));
        verify(() => mockAuthRemoteDataSource.register(params));
      },
    );

    test(
      'should return Left(Failure) when data source throws InternalException',
      () async {
        // arrange
        when(
          () => mockAuthRemoteDataSource.register(params),
        ).thenThrow(tInternalException);

        // act
        final result = await authRepositoryImpl.register(params);

        // assert
        expect(result, const Left(tFailure));
        verify(() => mockAuthRemoteDataSource.register(params));
      },
    );
  });

  group('logout repository test', () {
    const resultMatcher = tLogoutSuccess;

    test(
      'should return Right(String) when remote call is successful',
      () async {
        // arrange
        when(
          () => mockAuthRemoteDataSource.logout(),
        ).thenAnswer((_) async => tLogoutSuccess);
        when(
          () => mockAuthLocalDataSource.clearCache(),
        ).thenAnswer((_) async => {});

        // act
        final result = await authRepositoryImpl.logout();

        // assert
        expect(result, const Right(resultMatcher));
        verify(() => mockAuthRemoteDataSource.logout());
        verify(() => mockAuthLocalDataSource.clearCache());
      },
    );

    test(
      'should return Left(Failure) when data source throws InternalException',
      () async {
        // arrange
        when(
          () => mockAuthRemoteDataSource.logout(),
        ).thenThrow(tInternalException);

        // act
        final result = await authRepositoryImpl.logout();

        // assert
        expect(result, const Left(tFailure));
        verify(() => mockAuthRemoteDataSource.logout());
        verifyNever(() => mockAuthLocalDataSource.clearCache());
      },
    );
  });

  group('send otp repository test', () {
    const params = tSendOtpUseCaseParams;
    const resultMatcher = tSendOtpSuccess;

    test(
      'should return Right(String) when remote call is successful',
      () async {
        // arrange
        when(
          () => mockAuthRemoteDataSource.sendOtp(params),
        ).thenAnswer((_) async => resultMatcher);

        // act
        final result = await authRepositoryImpl.sendOtp(params);

        // assert
        expect(result, const Right(resultMatcher));
        verify(() => mockAuthRemoteDataSource.sendOtp(params));
      },
    );

    test(
      'should return Left(Failure) when data source throws InternalException',
      () async {
        // arrange
        when(
          () => mockAuthRemoteDataSource.sendOtp(params),
        ).thenThrow(tInternalException);

        // act
        final result = await authRepositoryImpl.sendOtp(params);
        // assert
        expect(result, const Left(tFailure));
        verify(() => mockAuthRemoteDataSource.sendOtp(params));
      },
    );
  });

  group('verify otp repository test', () {
    const params = tVerifyOtpUseCaseParamsSuccess;
    const resultMatcher = tVerifyOtpSuccess;

    test(
      'should return Right(String) when remote call is successful',
      () async {
        // arrange
        when(
          () => mockAuthRemoteDataSource.verifyOtp(params),
        ).thenAnswer((_) async => resultMatcher);

        // act
        final result = await authRepositoryImpl.verifyOtp(params);

        // assert
        expect(result, const Right(resultMatcher));
        verify(() => mockAuthRemoteDataSource.verifyOtp(params));
      },
    );

    test('should return Left(ServerFailure) when otp invalid', () async {
      // arrange
      when(
        () => mockAuthRemoteDataSource.verifyOtp(params),
      ).thenThrow(tServerException);

      // act
      final result = await authRepositoryImpl.verifyOtp(params);

      // assert
      expect(result, const Left(tServerFailure));
      verify(() => mockAuthRemoteDataSource.verifyOtp(params));
    });

    test(
      'should return Left(Failure) when data source throws InternalException',
      () async {
        // arrange
        when(
          () => mockAuthRemoteDataSource.verifyOtp(params),
        ).thenThrow(tInternalException);

        // act
        final result = await authRepositoryImpl.verifyOtp(params);
        // assert
        expect(result, const Left(tFailure));
        verify(() => mockAuthRemoteDataSource.verifyOtp(params));
      },
    );
  });
}
