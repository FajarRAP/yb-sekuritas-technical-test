abstract interface class AuthLocalDataSource {
  Future<void> cacheTokens({
    required String accessToken,
    required String refreshToken,
  });
  Future<void> clearCache();
  Future<String?> getAccessToken();
  Future<String?> getRefreshToken();
}
