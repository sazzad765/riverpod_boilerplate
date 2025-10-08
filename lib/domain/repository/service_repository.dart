import 'dart:io';

import 'package:service_app/domain/model/auth/user_response.dart';
import 'package:service_app/domain/model/base_response.dart';

abstract class ServiceRepository {
  Future<BaseResponse<UserResponse>> getProfile();

}
