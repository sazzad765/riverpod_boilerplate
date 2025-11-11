import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/model/category/service_category.dart';
import 'package:service_app/domain/repository/service_repository.dart';
import 'package:service_app/injection_container.dart';
import 'package:service_app/presentation/screen/home/provider/home_state.dart';

part 'home_notifier.g.dart';

@riverpod
class HomeNotifier extends _$HomeNotifier {
  @override
  HomeState build() {
    return const HomeState();
  }

  Future<BaseResponse> getCategory() async {
    final repository = getIt.get<ServiceRepository>();
    final result = await repository.getCategory();

    state = state.copyWith(categoryList: result.data?.data ?? []);

    return result;
  }

  Future<BaseResponse> getPromotion() async {
    final repository = getIt.get<ServiceRepository>();
    final result = await repository.promotion();

    state = state.copyWith(promotion: result.data);

    return result;
  }

  Future<BaseResponse> getStatistics() async {
    final repository = getIt.get<ServiceRepository>();
    final result = await repository.statistics();

    state = state.copyWith(statistics: result.data);

    return result;
  }
}
