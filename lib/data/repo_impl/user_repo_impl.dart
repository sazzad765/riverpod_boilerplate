import 'package:injectable/injectable.dart';
import 'package:service_app/data/api/api_client.dart';
import 'package:service_app/data/utils/api_exception_mapper.dart';
import 'package:service_app/domain/model/auth/user_response.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/domain/repository/user_repository.dart';

@LazySingleton(as: UserRepository)
class UserRepoImpl extends UserRepository {
  final ApiClient _client;

  UserRepoImpl({required ApiClient client}) : _client = client;

  @override
  Future<BaseResponse<UserResponse>> getProfile() =>
      _client.getProfile().onError(ApiExceptionMapper.toBaseResponse);
}
