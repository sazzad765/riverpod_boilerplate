import 'package:json_annotation/json_annotation.dart';

import 'package:service_app/domain/model/auth/user_response.dart';

part 'login_response.g.dart';

@JsonSerializable()
class LoginResponse {
  @JsonKey(name: "token")
  final String? token;
  @JsonKey(name: "user")
  final UserResponse? user;

  LoginResponse({this.token, this.user});

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);
}
