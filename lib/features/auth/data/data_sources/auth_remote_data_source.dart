import 'dart:convert';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/utils/json_reader.dart';
import '../../../../core/utils/json_reader_handler_mixin.dart';
import '../../domain/use_cases/login_use_case.dart';
import '../../domain/use_cases/register_use_case.dart';
import '../../domain/use_cases/send_otp_use_case.dart';
import '../../domain/use_cases/verify_otp_use_case.dart';
import '../model/login_response_model.dart';

abstract interface class AuthRemoteDataSource {
  Future<LoginResponseModel> login(LoginUseCaseParams params);
  Future<String> register(RegisterUseCaseParams params);
  Future<String> logout();
  Future<String> sendOtp(SendOtpUseCaseParams params);
  Future<String> verifyOtp(VerifyOtpUseCaseParams params);
}

class AuthRemoteDataSourceImpl
    with JsonReaderHandlerMixin
    implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl({required this.jsonReader});

  final JsonReader jsonReader;

  @override
  Future<LoginResponseModel> login(LoginUseCaseParams params) async {
    return await handleJsonReader(() async {
      final response = await jsonReader.read('assets/json/login.json');
      final data = jsonDecode(response);

      return LoginResponseModel.fromJson(data['data']);
    });
  }

  @override
  Future<String> register(RegisterUseCaseParams params) async {
    return await handleJsonReader(() async {
      final response = await jsonReader.read('assets/json/register.json');
      final data = jsonDecode(response);

      return data['message'];
    });
  }

  @override
  Future<String> logout() async {
    return await handleJsonReader(() async {
      final response = await jsonReader.read('assets/json/logout.json');
      final data = jsonDecode(response);

      return data['message'];
    });
  }

  @override
  Future<String> sendOtp(SendOtpUseCaseParams params) async {
    return await handleJsonReader(() async {
      final response = await jsonReader.read('assets/json/send_otp.json');
      final data = jsonDecode(response);

      return data['message'];
    });
  }

  @override
  Future<String> verifyOtp(VerifyOtpUseCaseParams params) async {
    return await handleJsonReader(() async {
      if (params.otp != 'AB12cd34') {
        final response = await jsonReader.read(
          'assets/json/verify_otp_error.json',
        );
        final data = jsonDecode(response);

        throw ServerException(message: data['message']);
      }

      final response = await jsonReader.read(
        'assets/json/verify_otp_success.json',
      );
      final data = jsonDecode(response);

      return data['message'];
    });
  }
}
