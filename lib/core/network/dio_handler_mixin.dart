import 'package:dio/dio.dart';

import '../errors/exceptions.dart';

mixin DioHandlerMixin {
  Future<T> handleDioRequest<T>(Future<T> Function() function) async {
    try {
      return await function();
    } on DioException catch (de) {
      switch (de.type) {
        case .connectionTimeout:
        case .sendTimeout:
        case .receiveTimeout:
        case .connectionError:
        case .unknown:
          throw NetworkException(
            message: 'Network Error: ${de.message}',
            code: de.response?.statusCode ?? 503,
          );

        case .badResponse:
          final data = de.response?.data;
          final message = switch (data) {
            final Map<String, dynamic> json =>
              json['message'] ?? 'Server Error',
            final String str => str.length > 100 ? str.substring(0, 100) : str,
            _ => 'Server Error',
          };

          throw ServerException(
            message: message,
            code: de.response?.statusCode ?? 400,
          );
        case .cancel:
          throw const InternalException(message: 'Request was cancelled');
        case .badCertificate:
          throw const InternalException(message: 'Bad certificate');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      if (e is NetworkException) rethrow;
      throw InternalException(message: '$e');
    }
  }
}
