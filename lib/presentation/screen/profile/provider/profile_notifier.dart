import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/repository/user_repository.dart';
import 'package:service_app/injection_container.dart';
import 'package:service_app/presentation/screen/auth/provider/auth_notifier.dart';
import 'package:service_app/presentation/screen/profile/provider/profile_state.dart';

part 'profile_notifier.g.dart';

@Riverpod(keepAlive: true)
class ProfileNotifier extends _$ProfileNotifier {
  @override
  ProfileState build() {
    return const ProfileState();
  }

  /// Fetch profile
  Future<BaseResponse<dynamic>> getProfile() async {
    final useCase = getIt.get<UserRepository>();
    final result = await useCase.getProfile();

    final authNotifier = ref.read(authProvider.notifier);

    if (result.status) {
      state = state.copyWith(profile: result.data, isLoading: false);
      await authNotifier.checkLogin();
    } else {
      state = state.copyWith(profile: null, isLoading: false);
      await authNotifier.logout();
    }

    return result;
  }
}
