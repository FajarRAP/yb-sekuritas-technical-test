class AppConfigs {
  const AppConfigs._();

  static const apiUrl = String.fromEnvironment('API_URL');
  static const newsApiUrl = String.fromEnvironment('NEWS_API_URL');
  static const newsApiKey = String.fromEnvironment('NEWS_API_KEY');
  static const accessTokenKey = String.fromEnvironment('ACCESS_TOKEN_KEY');
  static const refreshTokenKey = String.fromEnvironment('REFRESH_TOKEN_KEY');

  static const connectionTimeout = int.fromEnvironment('CONNECTION_TIMEOUT');
  static const receiveTimeout = int.fromEnvironment('RECEIVE_TIMEOUT');

  static const otpCountdown = 180;
}
