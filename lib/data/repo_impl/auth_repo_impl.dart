import 'package:injectable/injectable.dart';
import 'package:service_app/data/api/api_client.dart';
import 'package:service_app/data/utils/api_exception_mapper.dart';
import 'package:service_app/domain/model/auth/login_response.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/repository/auth_repository.dart';

@LazySingleton(as: AuthRepository)
class AuthRepoImpl extends AuthRepository {
  final ApiClient _client;

  AuthRepoImpl(this._client);

  @override
  Future<BaseResponse> login({
    required String email,
    required String password,
  }) => _client
      .login({"email": email, "password": password})
      .onError(ApiExceptionMapper.toBaseResponse);

  @override
  Future<BaseResponse<LoginResponse>> otpVerification({
    required String otp,
    required String email,
  }) => _client
      .otpVerify({"code": otp, "email": email})
      .onError(ApiExceptionMapper.toBaseResponse);

  @override
  Future<BaseResponse> registration({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) => _client
      .signup({
        "first_name": firstName,
        "last_name": lastName,
        "email": email,
        "password": password,
      })
      .onError(ApiExceptionMapper.toBaseResponse);
}
