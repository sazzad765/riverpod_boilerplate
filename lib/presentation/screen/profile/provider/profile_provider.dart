import 'package:flutter/cupertino.dart';
import 'package:service_app/domain/model/auth/user_response.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/repository/user_repository.dart';
import 'package:service_app/injection_container.dart';
import 'package:service_app/presentation/screen/auth/provider/auth_provider.dart';

class ProfileProvider extends ChangeNotifier {
  final AuthProvider authProvider;

  ProfileProvider({required this.authProvider});

  UserResponse? _profile;

  UserResponse? get profile => _profile;

  Future<BaseResponse<dynamic>> getProfile() async {
    final useCase = getIt.get<UserRepository>();
    final result = await useCase.getProfile();
    if (result.status) {
      _profile = result.data;
      await authProvider.checkLogin();
    } else {
      _profile = null;
      await authProvider.logout();
    }

    notifyListeners();
    return result;
  }
}
