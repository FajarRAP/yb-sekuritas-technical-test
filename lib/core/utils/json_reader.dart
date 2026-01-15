import 'package:flutter/services.dart';

class JsonReader {
  const JsonReader();

  Future<String> read(String path) => rootBundle.loadString(path);
}
