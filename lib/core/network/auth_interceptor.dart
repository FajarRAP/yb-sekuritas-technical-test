import 'package:dio/dio.dart';

import '../../features/auth/data/data_sources/auth_local_data_source.dart';

// Not yet implemented at any dio instance, but ready for future use.
class AuthInterceptor implements Interceptor {
  AuthInterceptor({required this.authLocalDataSource});

  final AuthLocalDataSource authLocalDataSource;

  var _isLogingOut = false;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final response = err.response;

    const excludedPaths = ['/login'];

    if (response?.statusCode == 401) {
      final currentPath = err.requestOptions.path;

      if (excludedPaths.any(currentPath.endsWith)) {
        return handler.next(err);
      }

      if (_isLogingOut) {
        return handler.next(err);
      }

      _isLogingOut = true;

      try {
        await authLocalDataSource.clearCache();
      } catch (e) {
        // sliently fail
      } finally {
        _isLogingOut = false;
      }
    }

    return handler.next(err);
  }

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    const unauthenticatedPaths = ['/login'];

    if (unauthenticatedPaths.any(options.path.contains)) {
      return handler.next(options);
    }

    final accessToken = await authLocalDataSource.getAccessToken();

    if (accessToken != null) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }

    options.headers['Accept'] = 'application/json';

    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    return handler.next(response);
  }
}
