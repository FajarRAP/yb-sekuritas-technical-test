import 'package:equatable/equatable.dart';

import '../../../../core/utils/typedefs.dart';
import 'user_model.dart';

class LoginResponseModel extends Equatable {
  const LoginResponseModel({
    required this.user,
    required this.accessToken,
    required this.refreshToken,
  });

  factory LoginResponseModel.fromJson(JsonMap json) {
    return LoginResponseModel(
      user: UserModel.fromJson(json['user']),
      accessToken: json['access_token'],
      refreshToken: json['refresh_token'],
    );
  }

  final UserModel user;
  final String accessToken;
  final String refreshToken;

  @override
  List<Object?> get props => [user, accessToken, refreshToken];
}
