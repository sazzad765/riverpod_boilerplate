import 'package:json_annotation/json_annotation.dart';

part 'user_response.g.dart';

@JsonSerializable()
class UserResponse {
  @JsonKey(name: "id")
  final int? id;
  @JsonKey(name: "first_name")
  final String? firstName;
  @JsonKey(name: "last_name")
  final String? lastName;
  @JsonKey(name: "profile_picture")
  final dynamic profilePicture;
  @JsonKey(name: "email")
  final String? email;
  @JsonKey(name: "role_id")
  final int? roleId;
  @JsonKey(name: "identification_number")
  final String? identificationNumber;
  @JsonKey(name: "type")
  final String? type;
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "google_id")
  final dynamic googleId;
  @JsonKey(name: "email_verified_at")
  final DateTime? emailVerifiedAt;
  @JsonKey(name: "last_login_at")
  final DateTime? lastLoginAt;

  UserResponse({
    this.id,
    this.firstName,
    this.lastName,
    this.profilePicture,
    this.email,
    this.roleId,
    this.identificationNumber,
    this.type,
    this.status,
    this.googleId,
    this.emailVerifiedAt,
    this.lastLoginAt,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) =>
      _$UserResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UserResponseToJson(this);
}
