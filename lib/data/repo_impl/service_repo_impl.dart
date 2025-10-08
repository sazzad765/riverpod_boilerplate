import 'package:injectable/injectable.dart';
import 'package:service_app/data/api/api_client.dart';
import 'package:service_app/data/utils/api_exception_mapper.dart';
import 'package:service_app/domain/model/auth/user_response.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/repository/service_repository.dart';
import 'package:service_app/domain/repository/user_repository.dart';

@LazySingleton(as: ServiceRepository)
class ServiceRepoImpl extends ServiceRepository {
  final ApiClient _client;

  ServiceRepoImpl({required ApiClient client}) : _client = client;

  @override
  Future<BaseResponse<UserResponse>> getProfile() =>
      _client.getProfile().onError(ApiExceptionMapper.toBaseResponse);
}
