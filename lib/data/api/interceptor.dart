import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:service_app/data/api/dio_client.dart';
import 'package:service_app/data/constant/api_constant.dart';
import 'package:service_app/domain/share_pref/shared_pref.dart';

class CustomInterceptors extends InterceptorsWrapper {
  CustomInterceptors({
    required SharePref sharePref,
    required DioClient dioClient,
    required Dio dio,
  }) : _sharePref = sharePref,
       _dioClient = dioClient,
       _dio = dio;

  final SharePref _sharePref;
  final DioClient _dioClient;
  final Dio _dio;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _sharePref.getToken();

    options.headers.addAll({if (token != '') 'Authorization': "Bearer $token"});

    var data = options.data ?? {};

    log('''🔥 Url: ${options.baseUrl}${options.path} 
    Headers: ${jsonEncode(options.headers)} 
    Data: ${jsonEncode(data)} 
    Param: ${options.queryParameters}''');
    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // final token = await _sharePref.getToken();
    // if (token != null && err.response?.statusCode == 401) {
    //   await _dioClient.getRefreshToken();
    //   final newToken = await _sharePref.getToken();
    //   if (newToken == null) return handler.next(err);
    //
    //   log('''After get refresh token
    //   ❌ Url: ${err.requestOptions.baseUrl}${err.requestOptions.path}
    //   Error: ${err.response.toString()}''');
    //
    //   return handler.resolve(await _dio.fetch(err.requestOptions));
    // }

    logError(err);
    return handler.next(err);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final data = response.data as Map;
    data.putIfAbsent('status_code', () => response.statusCode);
    response.data = data;

    if (_isErrorResponse(response.data)) {
      log(
        '''❌ Url: ${response.requestOptions.baseUrl}${response.requestOptions.path} 
      Response: ${jsonEncode(response.data)}''',
      );

      return handler.reject(
        DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: response.data,
        ),
      );
    }

    log(
      '''✅ Url: ${response.requestOptions.baseUrl}${response.requestOptions.path} 
    Response: ${jsonEncode(response.data)}''',
    );
    return handler.next(response);
  }

  bool _isErrorResponse(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data['success'] == false;
    }
    return false;
  }

  void logError(dynamic err) {
    final logMessage =
        '''❌ Url: ${err.requestOptions.baseUrl}${err.requestOptions.path} 
    Status Code: ${err.response?.statusCode}
    Error: ${err.response.toString()}''';
    final lines = logMessage.split('\n').take(10).toList();

    for (final line in lines) {
      log(line);
    }
  }
}
