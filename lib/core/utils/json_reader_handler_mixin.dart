import '../errors/exceptions.dart';

mixin JsonReaderHandlerMixin {
  Future<T> handleJsonReader<T>(Future<T> Function() jsonReaderFunction) async {
    try {
      final result = await jsonReaderFunction();

      return result;
    } catch (e) {
      if (e is ServerException) rethrow;
      if (e is NetworkException) rethrow;
      throw InternalException(message: '$e');
    }
  }
}
