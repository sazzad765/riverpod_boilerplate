import 'package:service_app/config/api_config.dart';
import 'package:service_app/domain/share_pref/shared_pref.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class DioClient {
  final SharePref _sharePerf;
  final Dio _dio;

  DioClient({required SharePref sharePerf})
    : _sharePerf = sharePerf,
      _dio = Dio(
        BaseOptions(
          baseUrl: ApiConfig.baseURL,
          contentType: "application/json",
        ),
      );

  // Future<void> getRefreshToken() async {
  //   try {
  //     final response = await _dio.post(
  //       'ApiConstant.refreshToken',
  //       data: {
  //         "refreshToken": _sharePerf.getRefreshToken(),
  //         "accessToken": _sharePerf.getToken(),
  //       },
  //     );
  //     if (response.statusCode == 200) {
  //       // final data = Login.fromJson(jsonDecode(response.data));
  //       // if (data.refreshToken != null && data.token != null) {
  //       //   _sharePerf.setToken(token: data.token ?? '');
  //       //   _sharePerf.setRefreshToken(token: data.refreshToken ?? '');
  //       // }
  //     } else {
  //       _sharePerf.removeSession();
  //     }
  //   } catch (e) {
  //     _sharePerf.removeSession();
  //   }
  // }
}
