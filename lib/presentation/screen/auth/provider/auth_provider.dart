import 'package:flutter/cupertino.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/share_pref/shared_pref.dart';
import 'package:service_app/injection_container.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  void checkLogin({bool isNotify = false}) async {
    final token = await getIt.get<SharePref>().getToken();
    if (token != null) {
      _isLoggedIn = true;
    } else {
      _isLoggedIn = false;
    }
    if (isNotify) notifyListeners();
  }

  void logout() {
    getIt.get<SharePref>().removeSession();
    checkLogin(isNotify: true);
    notifyListeners();
  }

  Future<BaseResponse> login({
    required String userName,
    required String password,
  }) async {
    // final useCase = getIt.get<LoginUseCase>();
    // final result = await useCase(
    //   userName: userName,
    //   password: password,
    // );
    // result.when(
    //   success: (value, message) {
    //     checkLogin();
    //   },
    //   failure: (failure) {
    //     checkLogin();
    //   },
    // );
    // notifyListeners();
    return BaseResponse();
  }

  // Future<BaseResponse<int>> registration({
  //   required RegistrationRequest request,
  // }) async {
  //   final useCase = getIt.get<RegistrationUseCase>();
  //   final result = await useCase(req: request);
  //   return BaseResponse();
  // }

  // Future<Result<dynamic>> registrationOtp({
  //   required String name,
  //   required int id,
  //   required int otp,
  // }) async {
  //   final useCase = getIt.get<RegistrationOtpUseCase>();
  //   final result = await useCase(name: name, id: id, otp: otp);
  //   notifyListeners();
  //   return result;
  // }
}
