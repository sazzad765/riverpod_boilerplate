import 'package:service_app/domain/model/auth/login_response.dart';
import 'package:service_app/domain/model/base_response.dart';

abstract class AuthRepository {
  Future<BaseResponse<dynamic>> login({
    required String email,
    required String password,
  });

  Future<BaseResponse<dynamic>> registration({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String mobile,
  });

  Future<BaseResponse<dynamic>> googleSignIn({
    required String firstName,
    required String lastName,
    required String email,
    required String googleId,
    String? identificationNumber,
  });

  Future<BaseResponse<LoginResponse>> otpVerification({
    required String otp,
    required String email,
  });
}
