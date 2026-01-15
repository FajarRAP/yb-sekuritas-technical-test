import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../common/constants/app_configs.dart';

abstract interface class AuthLocalDataSource {
  Future<void> cacheTokens({
    required String accessToken,
    required String refreshToken,
  });
  Future<void> clearCache();
  Future<String?> getAccessToken();
  Future<String?> getRefreshToken();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  const AuthLocalDataSourceImpl({required this.secureStorage});

  final FlutterSecureStorage secureStorage;

  @override
  Future<void> cacheTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await secureStorage.write(
      key: AppConfigs.accessTokenKey,
      value: accessToken,
    );
    await secureStorage.write(
      key: AppConfigs.refreshTokenKey,
      value: refreshToken,
    );
  }

  @override
  Future<void> clearCache() async {
    await secureStorage.deleteAll();
  }

  @override
  Future<String?> getAccessToken() async {
    return await secureStorage.read(key: AppConfigs.accessTokenKey);
  }

  @override
  Future<String?> getRefreshToken() async {
    return await secureStorage.read(key: AppConfigs.refreshTokenKey);
  }
}
