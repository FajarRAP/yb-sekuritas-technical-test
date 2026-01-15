import '../errors/exceptions.dart';

mixin JsonReaderHandlerMixin {
  Future<T> handleJsonReader<T>(Future<T> Function() jsonReaderFunction) async {
    try {
      final result = await jsonReaderFunction();

      return result;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }
}
