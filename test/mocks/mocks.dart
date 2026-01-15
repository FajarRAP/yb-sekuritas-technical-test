import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mocktail/mocktail.dart';
import 'package:yb_sekuritas_technical_test/core/utils/json_reader.dart';
import 'package:yb_sekuritas_technical_test/features/auth/data/data_sources/auth_local_data_source.dart';
import 'package:yb_sekuritas_technical_test/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:yb_sekuritas_technical_test/features/news/data/data_sources/news_remote_data_source.dart';

class MockJsonReader extends Mock implements JsonReader {}

class MockFlutterSecureStorage extends Mock implements FlutterSecureStorage {}

class MockDio extends Mock implements Dio {}

class MockAuthLocalDataSource extends Mock implements AuthLocalDataSource {}

class MockAuthRemoteDataSource extends Mock implements AuthRemoteDataSource {}

class MockNewsRemoteDataSource extends Mock implements NewsRemoteDataSource {}
