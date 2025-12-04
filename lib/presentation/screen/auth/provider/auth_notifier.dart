import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/repository/auth_repository.dart';
import 'package:service_app/domain/share_pref/shared_pref.dart';
import 'package:service_app/injection_container.dart';
import 'package:service_app/presentation/screen/auth/provider/auth_state.dart';
import 'package:service_app/presentation/screen/profile/provider/profile_notifier.dart';

part 'auth_notifier.g.dart';

@Riverpod(keepAlive: true)
class AuthNotifier extends _$AuthNotifier {
  @override
  AuthState build() {
    return const AuthState(isLoggedIn: false);
  }

  Future<void> checkLogin() async {
    final token = await getIt.get<SharePref>().getToken();
    state = state.copyWith(isLoggedIn: token != null && token.isNotEmpty);
  }

  Future<void> logout() async {
    await getIt.get<SharePref>().removeSession();
    await checkLogin();
  }

  Future<BaseResponse> login({
    required String userName,
    required String password,
  }) async {
    final useCase = getIt.get<AuthRepository>();
    final result = await useCase.login(email: userName, password: password);
    await checkLogin();
    return result;
  }

  Future<BaseResponse> otpVerification({
    required String email,
    required String code,
  }) async {
    final useCase = getIt.get<AuthRepository>();
    final result = await useCase.otpVerification(otp: code, email: email);
    await ref.read(profileProvider.notifier).getProfile();
    return result;
  }

  Future<BaseResponse> registration({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String mobile,
  }) async {
    final useCase = getIt.get<AuthRepository>();
    final result = await useCase.registration(
      firstName: firstName,
      lastName: lastName,
      email: email,
      password: password,
      mobile: mobile,
    );
    await checkLogin();
    return result;
  }

  Future<BaseResponse> loginWithGoogle({
    required String firstName,
    required String lastName,
    required String email,
    required String googleId,
    String? identificationNumber,
  }) async {
    final useCase = getIt.get<AuthRepository>();
    final result = await useCase.googleSignIn(
      firstName: firstName,
      lastName: lastName,
      email: email,
      googleId: googleId,
    );
    return result;
  }
}
