import 'package:service_app/domain/share_pref/shared_pref.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: SharePref)
class SharePrefImpl extends SharePref {
  final _sharedPref = const FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock,
    ),
  );

  static const _kTokenKey = '_token_key_';
  static const _kRefreshTokenKey = '_refresh_token_key_';
  static const _kUserIdKey = '_user_id_key_';
  static const _kUserRoleKey = '_user_role_key_';

  @override
  Future<String?> getToken() async {
    return await _sharedPref.read(key: _kTokenKey);
  }

  @override
  Future<int?> getUserId() async {
    final id = await _sharedPref.read(key: _kUserIdKey);
    return int.tryParse(id ?? '');
  }

  @override
  void setRefreshToken({required String token}) {
    _sharedPref.write(key: _kRefreshTokenKey, value: token);
  }

  @override
  void setToken({required String token}) {
    _sharedPref.write(key: _kTokenKey, value: token);
  }

  @override
  void setUserId({required int userId}) {
    _sharedPref.write(key: _kUserIdKey, value: userId.toString());
  }

  @override
  void removeSession() {
    _sharedPref.delete(key: _kTokenKey);
    _sharedPref.delete(key: _kUserIdKey);
    _sharedPref.delete(key: _kUserRoleKey);
    _sharedPref.delete(key: _kRefreshTokenKey);
  }



  @override
  void setSession({
    required String token,
    int? userId,
  }) {
    _sharedPref.write(key: _kTokenKey, value: token);
    _sharedPref.write(key: _kUserIdKey, value: userId.toString());
  }

  @override
  Future<int?> getRoleId() async {
    final id = await _sharedPref.read(key: _kUserRoleKey);
    return int.tryParse(id ?? '');
  }

  @override
  void setRole({required int id}) {
    _sharedPref.write(key: _kUserRoleKey, value: id.toString());
  }
}
