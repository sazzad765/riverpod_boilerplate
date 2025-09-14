import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:service_app/data/constant/api_constant.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/share_pref/shared_pref.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class DioClient {
  final SharePref _sharePerf;
  final Dio _dio;

  DioClient({required SharePref sharePerf})
      : _sharePerf = sharePerf,
        _dio = Dio(
          BaseOptions(
            baseUrl: ApiConstant.baseURL,
            contentType: "application/json",
          ),
        );

  Future<BaseResponse> uploadImage({
    File? profile,
    File? identity,
    File? certificate,
  }) async {
    final body = FormData.fromMap({
      if (profile != null) ...{
        "profile_image": await MultipartFile.fromFile(profile.path,
            filename: profile.path.split('/').last),
      },
      if (identity != null) ...{
        "identity_scan": await MultipartFile.fromFile(identity.path,
            filename: identity.path.split('/').last),
      },
      if (certificate != null) ...{
        "certificate": await MultipartFile.fromFile(certificate.path,
            filename: certificate.path.split('/').last),
      },
    });

    final token = await _sharePerf.getToken();
    try {
      final result = await _dio.post(
        'panel/profile-setting/images',
        data: body,
        options: Options(headers: {
          'x-api-key': ApiConstant.apiKey,
          'Authorization': 'Bearer $token',
        }),
      );
      return BaseResponse.fromJson(result.data, (p0) => p0);
    } catch (e) {
      print(e);
      rethrow;
    }
  }

  Future<BaseResponse> submitWritten({
    required int quizId,
    required int resultId,
    required List<File> files,
  }) async {
    FormData formData = FormData.fromMap({"quiz_result_id": resultId});

    for (int i = 0; i < files.length; i++) {
      formData.files.add(MapEntry(
        "file[$i]",
        await MultipartFile.fromFile(files[i].path,
            filename: files[i].path.split('/').last),
      ));
    }
    log('${formData.files}');
    final token = await _sharePerf.getToken();

    final result = await _dio.post(
      'panel/quizzes/$quizId/store-result',
      data: formData,
      options: Options(headers: {
        "Content-Type": "multipart/form-data",
        'x-api-key': ApiConstant.apiKey,
        'Authorization': 'Bearer $token',
      }),
    );
    print(result.data.toString());
    return BaseResponse.fromJson(result.data, (p0) => p0);
  }

  Future<dynamic> paymentRequest({
    required int gateway,
    required int order,
  }) async {
    final token = await _sharePerf.getToken();
    try {
      final result = await _dio.post(
        'panel/payments/request',
        data: {"gateway_id": gateway, "order_id": order},
        options: Options(headers: {
          'x-api-key': ApiConstant.apiKey,
          'Authorization': 'Bearer $token',
        }),
      );
      return result.data;
    } catch (e) {
      rethrow;
    }
  }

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
