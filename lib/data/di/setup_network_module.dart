import 'package:dio/dio.dart';
import 'package:service_app/data/api/api_client.dart';
import 'package:service_app/data/api/interceptor.dart';
import 'package:service_app/data/constant/api_constant.dart';
import 'package:service_app/injection_container.dart';

Future<void> setupNetworkModule() async {
  getIt.registerLazySingleton<ApiClient>(
    () => ApiClient(
      Dio(
          BaseOptions(
            contentType: "application/json",
            baseUrl: ApiConstant.baseURL,
          ),
        )
        ..interceptors.add(
          CustomInterceptors(
            sharePref: getIt(),
            dioClient: getIt(),
            dio: Dio(),
          ),
        ),
    ),
  );
}
