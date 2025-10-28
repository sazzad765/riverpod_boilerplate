import 'package:service_app/domain/model/auth/user_response.dart';

class ProfileState {
  final UserResponse? profile;
  final bool isLoading;

  const ProfileState({this.profile, this.isLoading = false});

  ProfileState copyWith({UserResponse? profile, bool? isLoading}) {
    return ProfileState(
      profile: profile ?? this.profile,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
