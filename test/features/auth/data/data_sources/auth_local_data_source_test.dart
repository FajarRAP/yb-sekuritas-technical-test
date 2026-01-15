import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:yb_sekuritas_technical_test/common/constants/app_configs.dart';
import 'package:yb_sekuritas_technical_test/core/errors/exceptions.dart';
import 'package:yb_sekuritas_technical_test/features/auth/data/data_sources/auth_local_data_source.dart';

import '../../../../mocks/mocks.dart';
import '../../../../test_data/auth_test_data.dart';
import '../../../../test_data/test_data.dart';

void main() {
  late AuthLocalDataSource dataSource;
  late MockFlutterSecureStorage mockFlutterSecureStorage;

  setUp(() {
    mockFlutterSecureStorage = MockFlutterSecureStorage();
    dataSource = AuthLocalDataSourceImpl(
      secureStorage: mockFlutterSecureStorage,
    );
  });

  group('cache tokens local data source test', () {
    final accessToken = tLoginSuccess.accessToken;
    final refreshToken = tLoginSuccess.refreshToken;

    test(
      'should call write on secure storage with correct keys and values',
      () async {
        // arrange
        when(
          () => mockFlutterSecureStorage.write(
            key: any(named: 'key'),
            value: any(named: 'value'),
          ),
        ).thenAnswer((_) async => {});
        when(
          () => mockFlutterSecureStorage.write(
            key: any(named: 'key'),
            value: any(named: 'value'),
          ),
        ).thenAnswer((_) async => {});

        // act
        await dataSource.cacheTokens(
          accessToken: accessToken,
          refreshToken: refreshToken,
        );

        // assert
        verify(
          () => mockFlutterSecureStorage.write(
            key: AppConfigs.accessTokenKey,
            value: accessToken,
          ),
        );
        verify(
          () => mockFlutterSecureStorage.write(
            key: AppConfigs.refreshTokenKey,
            value: refreshToken,
          ),
        );
      },
    );

    test('should throw CacheException when unexpected error occur', () async {
      // arrange
      when(
        () => mockFlutterSecureStorage.write(
          key: any(named: 'key'),
          value: any(named: 'value'),
        ),
      ).thenThrow(tCacheException);

      // act
      final result = dataSource.cacheTokens(
        accessToken: accessToken,
        refreshToken: refreshToken,
      );

      // assert
      await expectLater(result, throwsA(isA<CacheException>()));
      verify(
        () => mockFlutterSecureStorage.write(
          key: AppConfigs.accessTokenKey,
          value: accessToken,
        ),
      );
      verifyNever(
        () => mockFlutterSecureStorage.write(
          key: AppConfigs.refreshTokenKey,
          value: refreshToken,
        ),
      );
    });
  });

  group('clear cache local data source test', () {
    test('should call deleteAll', () async {
      // arrange
      when(
        () => mockFlutterSecureStorage.deleteAll(),
      ).thenAnswer((_) async => {});

      // act
      await dataSource.clearCache();

      // assert
      verify(() => mockFlutterSecureStorage.deleteAll());
    });

    test('should throw CacheException when unexpected error occur', () async {
      // arrange
      when(
        () => mockFlutterSecureStorage.deleteAll(),
      ).thenThrow(tCacheException);

      // act
      final result = dataSource.clearCache();

      // assert
      await expectLater(result, throwsA(isA<CacheException>()));
      verify(() => mockFlutterSecureStorage.deleteAll());
    });
  });

  group('get access token cache local data source test', () {
    final accessToken = tLoginSuccess.accessToken;

    test('should return String? when success', () async {
      // arrange
      when(
        () => mockFlutterSecureStorage.read(key: any(named: 'key')),
      ).thenAnswer((_) async => accessToken);

      // act
      final result = await dataSource.getAccessToken();

      // assert
      expect(result, accessToken);
      verify(
        () => mockFlutterSecureStorage.read(key: AppConfigs.accessTokenKey),
      );
    });

    test('should throw CacheException when unexpected error occur', () async {
      // arrange
      when(
        () => mockFlutterSecureStorage.read(key: any(named: 'key')),
      ).thenThrow(tCacheException);

      // act
      final result = dataSource.getAccessToken();

      // assert
      await expectLater(result, throwsA(isA<CacheException>()));
      verify(
        () => mockFlutterSecureStorage.read(key: AppConfigs.accessTokenKey),
      );
    });
  });

  group('get refresh token cache local data source test', () {
    final refreshToken = tLoginSuccess.refreshToken;

    test('should return String? when success', () async {
      // arrange
      when(
        () => mockFlutterSecureStorage.read(key: any(named: 'key')),
      ).thenAnswer((_) async => refreshToken);

      // act
      final result = await dataSource.getRefreshToken();
      // assert
      expect(result, refreshToken);
      verify(
        () => mockFlutterSecureStorage.read(key: AppConfigs.refreshTokenKey),
      );
    });

    test('should throw CacheException when unexpected error occur', () async {
      // arrange
      when(
        () => mockFlutterSecureStorage.read(key: any(named: 'key')),
      ).thenThrow(tCacheException);

      // act
      final result = dataSource.getRefreshToken();

      // assert
      await expectLater(result, throwsA(isA<CacheException>()));
      verify(
        () => mockFlutterSecureStorage.read(key: AppConfigs.refreshTokenKey),
      );
    });
  });
}
