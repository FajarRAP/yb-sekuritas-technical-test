import 'package:yb_sekuritas_technical_test/features/auth/data/model/login_response_model.dart';
import 'package:yb_sekuritas_technical_test/features/auth/data/model/user_model.dart';
import 'package:yb_sekuritas_technical_test/features/auth/domain/entities/user_entity.dart';
import 'package:yb_sekuritas_technical_test/features/auth/domain/use_cases/login_use_case.dart';
import 'package:yb_sekuritas_technical_test/features/auth/domain/use_cases/register_use_case.dart';
import 'package:yb_sekuritas_technical_test/features/auth/domain/use_cases/send_otp_use_case.dart';

const tUserEntity = UserEntity(
  id: 1,
  name: 'Fajar',
  email: 'fajar@example.com',
);
const tUserModel = UserModel(id: 1, name: 'Fajar', email: 'fajar@example.com');

const tLoginUseCaseParams = LoginUseCaseParams(
  email: 'fajar@example.com',
  password: 'password',
);
const tLoginSuccess = LoginResponseModel(
  user: UserModel(id: 1, name: 'Fajar', email: 'fajar@example.com'),
  accessToken: 'access_token_value',
  refreshToken: 'refresh_token_value',
);

const tRegisterUseCaseParams = RegisterUseCaseParams(
  fullname: 'Fajar',
  email: 'fajar@example.com',
  password: 'password',
  confirmPassword: 'password',
);
const tRegisterSuccess = 'Register successful';

const tLogoutSuccess = 'User logged out successfully.';

const tSendOtpUseCaseParams = SendOtpUseCaseParams(
  email: 'fajar@example.com',
  type: 'login',
);
const tSendOtpSuccess = 'Otp sent successfully';
