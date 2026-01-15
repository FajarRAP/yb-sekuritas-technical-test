import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:yb_sekuritas_technical_test/core/errors/exceptions.dart';
import 'package:yb_sekuritas_technical_test/features/auth/data/data_sources/auth_remote_data_source.dart';

import '../../../../core/utils/fixture_reader.dart';
import '../../../../mocks/mocks.dart';
import '../../../../test_data/auth_test_data.dart';
import '../../../../test_data/test_data.dart';

void main() {
  late AuthRemoteDataSource dataSource;
  late MockJsonReader mockJsonReader;

  setUp(() {
    mockJsonReader = MockJsonReader();
    dataSource = AuthRemoteDataSourceImpl(jsonReader: mockJsonReader);
  });

  group('login remote data sources test', () {
    const reader = FixtureReader(domain: 'auth');
    const params = tLoginUseCaseParams;
    const resultMatcher = tLoginSuccess;

    test(
      'should return LoginResponseModel when request status code is 200',
      () async {
        // arrange
        final jsonString = reader.dataSource('login.json');
        when(
          () => mockJsonReader.read(any()),
        ).thenAnswer((_) async => jsonString);

        // act
        final result = await dataSource.login(params);

        // assert
        expect(result, resultMatcher);
      },
    );

    test(
      'should throw InternalException when an unexpected error occurs',
      () async {
        // arrange
        when(() => mockJsonReader.read(any())).thenThrow(tInternalException);

        // act
        final result = dataSource.login(params);

        // assert
        await expectLater(result, throwsA(isA<InternalException>()));
      },
    );
  });

  group('register remote data sources test', () {
    const reader = FixtureReader(domain: 'auth');
    const params = tRegisterUseCaseParams;
    const resultMatcher = tRegisterSuccess;

    test('should return String when request status code is 200', () async {
      // arrange
      final jsonString = reader.dataSource('register.json');
      when(
        () => mockJsonReader.read(any()),
      ).thenAnswer((_) async => jsonString);

      // act
      final result = await dataSource.register(params);

      // assert
      expect(result, resultMatcher);
    });

    test(
      'should throw InternalException when an unexpected error occurs',
      () async {
        // arrange
        when(() => mockJsonReader.read(any())).thenThrow(tInternalException);

        // act
        final result = dataSource.register(params);

        // assert
        await expectLater(result, throwsA(isA<InternalException>()));
      },
    );
  });

  group('logout remote data sources test', () {
    const reader = FixtureReader(domain: 'auth');
    const resultMatcher = tLogoutSuccess;

    test('should return String when request status code is 200', () async {
      // arrange
      final jsonString = reader.dataSource('logout.json');
      when(
        () => mockJsonReader.read(any()),
      ).thenAnswer((_) async => jsonString);

      // act
      final result = await dataSource.logout();

      // assert
      expect(result, resultMatcher);
    });

    test(
      'should throw InternalException when an unexpected error occurs',
      () async {
        // arrange
        when(() => mockJsonReader.read(any())).thenThrow(tInternalException);

        // act
        final result = dataSource.logout();

        // assert
        await expectLater(result, throwsA(isA<InternalException>()));
      },
    );
  });

  group('send otp remote data sources test', () {
    const reader = FixtureReader(domain: 'auth');
    const params = tSendOtpUseCaseParams;
    const resultMatcher = tSendOtpSuccess;

    test('should return String when request status code is 200', () async {
      // arrange
      final jsonString = reader.dataSource('send_otp.json');
      when(
        () => mockJsonReader.read(any()),
      ).thenAnswer((_) async => jsonString);

      // act
      final result = await dataSource.sendOtp(params);

      // assert
      expect(result, resultMatcher);
    });

    test(
      'should throw InternalException when an unexpected error occurs',
      () async {
        // arrange
        when(() => mockJsonReader.read(any())).thenThrow(tInternalException);

        // act
        final result = dataSource.sendOtp(params);

        // assert
        await expectLater(result, throwsA(isA<InternalException>()));
      },
    );
  });

  group('verify otp remote data sources test', () {
    const reader = FixtureReader(domain: 'auth');
    const params = tVerifyOtpUseCaseParamsSuccess;
    const resultMatcher = tVerifyOtpSuccess;
    const paramsError = tVerifyOtpUseCaseParamsError;

    test('should return String when request status code is 200', () async {
      // arrange
      final jsonString = reader.dataSource('verify_otp_success.json');
      when(
        () => mockJsonReader.read(any()),
      ).thenAnswer((_) async => jsonString);

      // act
      final result = await dataSource.verifyOtp(params);

      // assert
      expect(result, resultMatcher);
    });

    test('should throw ServerException when otp invalid', () async {
      // arrange
      final jsonString = reader.dataSource('verify_otp_error.json');
      when(
        () => mockJsonReader.read(any()),
      ).thenAnswer((_) async => jsonString);

      // act
      final result = dataSource.verifyOtp(paramsError);

      // assert
      await expectLater(result, throwsA(isA<ServerException>()));
    });

    test(
      'should throw InternalException when an unexpected error occurs',
      () async {
        // arrange
        when(() => mockJsonReader.read(any())).thenThrow(tInternalException);

        // act
        final result = dataSource.verifyOtp(params);

        // assert
        await expectLater(result, throwsA(isA<InternalException>()));
      },
    );
  });
}
