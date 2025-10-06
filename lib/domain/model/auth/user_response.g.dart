// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserResponse _$UserResponseFromJson(Map<String, dynamic> json) => UserResponse(
  id: (json['id'] as num?)?.toInt(),
  firstName: json['first_name'] as String?,
  lastName: json['last_name'] as String?,
  profilePicture: json['profile_picture'],
  email: json['email'] as String?,
  roleId: (json['role_id'] as num?)?.toInt(),
  identificationNumber: json['identification_number'] as String?,
  type: json['type'] as String?,
  status: json['status'] as String?,
  googleId: json['google_id'],
  emailVerifiedAt: json['email_verified_at'] == null
      ? null
      : DateTime.parse(json['email_verified_at'] as String),
  lastLoginAt: json['last_login_at'] == null
      ? null
      : DateTime.parse(json['last_login_at'] as String),
);

Map<String, dynamic> _$UserResponseToJson(UserResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'profile_picture': instance.profilePicture,
      'email': instance.email,
      'role_id': instance.roleId,
      'identification_number': instance.identificationNumber,
      'type': instance.type,
      'status': instance.status,
      'google_id': instance.googleId,
      'email_verified_at': instance.emailVerifiedAt?.toIso8601String(),
      'last_login_at': instance.lastLoginAt?.toIso8601String(),
    };
