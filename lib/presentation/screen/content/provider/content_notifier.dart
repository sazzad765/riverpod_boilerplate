import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/repository/other_repository.dart';
import 'package:service_app/domain/repository/user_repository.dart';
import 'package:service_app/injection_container.dart';
import 'package:service_app/presentation/screen/auth/provider/auth_notifier.dart';
import 'package:service_app/presentation/screen/content/provider/content_state.dart';
import 'package:service_app/presentation/screen/profile/provider/profile_state.dart';

part 'content_notifier.g.dart';

@Riverpod()
class ContentNotifier extends _$ContentNotifier {
  @override
  ContentState build() {
    return const ContentState();
  }

  Future<BaseResponse<dynamic>> getAboutUs() async {
    state = state.copyWith(isLoading: true);

    final useCase = getIt.get<OtherRepository>();
    final result = await useCase.getAboutUs();

    state = state.copyWith(aboutUs: result.data, isLoading: false);

    return result;
  }

  Future<BaseResponse<dynamic>> getPrivacy() async {
    state = state.copyWith(isLoading: true);

    final useCase = getIt.get<OtherRepository>();
    final result = await useCase.getPrivacy();
    state = state.copyWith(privacy: result.data, isLoading: false);

    return result;
  }

  Future<BaseResponse<dynamic>> getContactUs() async {
    state = state.copyWith(isLoading: true);

    final useCase = getIt.get<OtherRepository>();
    final result = await useCase.getContactUs();
    state = state.copyWith(contactUs: result.data, isLoading: false);

    return result;
  }
}
