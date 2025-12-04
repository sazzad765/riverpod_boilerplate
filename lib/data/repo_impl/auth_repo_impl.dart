import 'package:injectable/injectable.dart';
import 'package:service_app/data/api/api_client.dart';
import 'package:service_app/data/utils/api_exception_mapper.dart';
import 'package:service_app/domain/model/auth/login_response.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/repository/auth_repository.dart';
import 'package:service_app/domain/share_pref/shared_pref.dart';

@LazySingleton(as: AuthRepository)
class AuthRepoImpl extends AuthRepository {
  final SharePref _sharePref;
  final ApiClient _client;

  AuthRepoImpl({required SharePref sharePref, required ApiClient client})
    : _sharePref = sharePref,
      _client = client;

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
  }) async {
    final result = await _client
        .otpVerify({"code": otp, "email": email})
        .onError(ApiExceptionMapper.toBaseResponse);
    _sharePref.setSession(
      token: result.data?.token ?? '',
      userId: result.data?.user?.id,
    );

    return result;
  }

  @override
  Future<BaseResponse> registration({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String mobile,
  }) => _client
      .signup({
        "first_name": firstName,
        "last_name": lastName,
        "email": email,
        "password": password,
        "mobile_no": mobile,
      })
      .onError(ApiExceptionMapper.toBaseResponse);

  @override
  Future<BaseResponse<dynamic>> googleSignIn({
    required String firstName,
    required String lastName,
    required String email,
    required String googleId,
    String? identificationNumber,
  }) async {
    final result = await _client
        .googleSignIn({
          "first_name": firstName,
          "last_name": lastName,
          "email": email,
          "google_id": googleId,
          "identification_number": identificationNumber,
          'type': 'customer',
        })
        .onError(ApiExceptionMapper.toBaseResponse);
    _sharePref.setSession(
      token: result.data?.token ?? '',
      userId: result.data?.user?.id,
    );

    return result;
  }
}
