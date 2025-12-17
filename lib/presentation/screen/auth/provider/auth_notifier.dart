import 'package:service_app/domain/model/auth/login_response.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/repository/auth_repository.dart';
import 'package:service_app/domain/share_pref/shared_pref.dart';
import 'package:service_app/injection_container.dart';
import 'package:service_app/presentation/screen/auth/provider/auth_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_notifier.g.dart';

@Riverpod(keepAlive: true)
class AuthNotifier extends _$AuthNotifier {
  @override
  AuthState build() {
    return const AuthState(isLoggedIn: false);
  }

  Future<void> checkLogin() async {
    final token = getIt.get<SharePref>().getToken;
    state = state.copyWith(isLoggedIn: token != '' && token != '');
  }

  Future<void> logout() async {
    await getIt.get<SharePref>().removeSession();
    await checkLogin();
  }

  Future<BaseResponse<dynamic>> login({
    required String userName,
    required String password,
    required int centerId,
  }) async {
    final useCase = getIt.get<AuthRepository>();
    final result = await useCase.login(email: userName, password: password);
    await checkLogin();
    return result;
  }

  Future<BaseResponse> otpVerification({
    required String redirectToken,
    required String code,
  }) async {
    final useCase = getIt.get<AuthRepository>();
    final result = await useCase.otpVerification(
      otp: code,
      email: redirectToken,
    );
    checkLogin();
    return result;
  }
}
