import 'package:flutter/services.dart';

class JsonReader {
  Future<String> read(String path) => rootBundle.loadString(path);
}
