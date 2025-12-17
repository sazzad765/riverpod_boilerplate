import 'package:service_app/domain/share_pref/shared_pref.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharePrefImpl extends SharePref {
  static const _kTokenKey = '_token_key_';
  static const _kRefreshTokenKey = '_refresh_token_key_';
  static const _kUserIdKey = '_user_id_key_';
  static const _kLanguageKey = '_language_key_';
  static const _kCenterIdKey = '_center_id_key_';
  static const _kUserNameKey = '_user_name_key_';
  static const _kNameKey = '_name_key_';
  static const _kRolesKey = '_roles_key_';

  final SharedPreferences _prefs;

  SharePrefImpl(this._prefs);

  @override
  String? get getToken => _prefs.getString(_kTokenKey);

  @override
  int? get getUserId => _prefs.getInt(_kUserIdKey);

  @override
  void setToken({required String token}) => _prefs.setString(_kTokenKey, token);

  @override
  void setRefreshToken({required String token}) =>
      _prefs.setString(_kRefreshTokenKey, token);

  @override
  void setUserId({required int userId}) => _prefs.setInt(_kUserIdKey, userId);

  @override
  void setSession({
    required String token,
    required int userId,
    required int role,
    required String userName,
    required String name,
    required String refreshToken,
    required List<int> roles,
  }) {
    _prefs.setString(_kTokenKey, token);
    _prefs.setString(_kRefreshTokenKey, refreshToken);
    _prefs.setString(_kUserNameKey, userName);
    _prefs.setString(_kNameKey, name);
    _prefs.setInt(_kUserIdKey, userId);
    _prefs.setStringList(_kRolesKey, roles.map((e) => e.toString()).toList());
  }

  @override
  Future<void> removeSession() async {
    await Future.wait([
      _prefs.remove(_kTokenKey),
      _prefs.remove(_kUserIdKey),
      _prefs.remove(_kRefreshTokenKey),
      _prefs.remove(_kUserNameKey),
      _prefs.remove(_kNameKey),
      _prefs.remove(_kCenterIdKey),
      _prefs.remove(_kRolesKey),
    ]);
  }

  @override
  String? getLanguage() => _prefs.getString(_kLanguageKey);

  @override
  void setLanguage({required String languageCode}) =>
      _prefs.setString(_kLanguageKey, languageCode);

  @override
  void setCenterId(int id) {
    _prefs.setInt(_kCenterIdKey, id);
  }

  @override
  int? get getCenterId => _prefs.getInt(_kCenterIdKey);

  @override
  ({String? name, int? userId, String? userName})? get getUser {
    return (
      name: _prefs.getString(_kNameKey),
      userId: _prefs.getInt(_kUserIdKey),
      userName: _prefs.getString(_kUserNameKey),
    );
  }

  @override
  List<int> get getRoles =>
      _prefs.getStringList(_kRolesKey)?.map(int.parse).toList() ?? [];

  @override
  void setRoles({required List<int> roles}) =>
      _prefs.setStringList(_kRolesKey, roles.map((e) => e.toString()).toList());
}
