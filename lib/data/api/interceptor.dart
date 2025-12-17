import 'dart:convert';
import 'dart:developer';

import 'package:service_app/data/api/dio_client.dart';
import 'package:service_app/domain/share_pref/shared_pref.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:service_app/presentation/widget/session_expire_dialog.dart';

import '../../main.dart';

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
    final token = _sharePref.getToken;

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

    if (err.response?.statusCode == 401) {
      sessionExpireDialog();
    }

    logError(err);
    return handler.next(err);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final data = response.data as Map;
    data.putIfAbsent('status_code', () => response.statusCode);
    response.data = data;
    log(
      '''✅ Url: ${response.requestOptions.baseUrl}${response.requestOptions.path} 
    Response: ${jsonEncode(response.data)}''',
    );
    return handler.next(response);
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

  void sessionExpireDialog() async {
    await Future.delayed(Duration(milliseconds: 100));
    final context = appRouter.navigatorKey.currentContext;
    if (context != null && context.mounted) {
      showDialog(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context) {
          return SessionExpireDialog();
        },
      );
    }
  }
}
