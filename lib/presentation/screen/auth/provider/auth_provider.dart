import 'package:flutter/cupertino.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/repository/auth_repository.dart';
import 'package:service_app/domain/share_pref/shared_pref.dart';
import 'package:service_app/injection_container.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  Future<void> checkLogin({bool isNotify = false}) async {
    final token = await getIt.get<SharePref>().getToken();
    if (token == null || token == '') {
      _isLoggedIn = false;
    } else {
      _isLoggedIn = true;
    }
    if (isNotify) notifyListeners();
  }

  Future<void> logout() async {
    getIt.get<SharePref>().removeSession();
    await checkLogin(isNotify: true);
    notifyListeners();
  }

  Future<BaseResponse> login({
    required String userName,
    required String password,
  }) async {
    final useCase = getIt.get<AuthRepository>();
    final result = await useCase.login(email: userName, password: password);
    return result;
  }

  Future<BaseResponse> otpVerification({
    required String email,
    required String code,
  }) async {
    final useCase = getIt.get<AuthRepository>();
    final result = await useCase.otpVerification(otp: code, email: email);
    return result;
  }

  Future<BaseResponse> registration({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    final useCase = getIt.get<AuthRepository>();
    final result = await useCase.registration(
      firstName: firstName,
      lastName: lastName,
      email: email,
      password: password,
    );
    return result;
  }
}
