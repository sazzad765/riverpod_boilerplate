import 'package:service_app/domain/share_pref/shared_pref.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharePrefImpl extends SharePref {
  static const _kTokenKey = '_token_key_';
  static const _kRefreshTokenKey = '_refresh_token_key_';
  static const _kUserIdKey = '_user_id_key_';
  static const _kUserRoleKey = '_user_role_key_';
  static const _kLanguageKey = '_language_key_';
  // Notification keys
  static const _kBookingNotificationKey = '_booking_notification_key_';
  static const _kMessageNotificationKey = '_message_notification_key_';
  static const _kSoundEnabledKey = '_sound_enabled_key_';

  final SharedPreferences _prefs;

  SharePrefImpl(this._prefs);

  @override
  Future<String?> getToken() async => _prefs.getString(_kTokenKey);

  @override
  Future<int?> getUserId() async => _prefs.getInt(_kUserIdKey);

  @override
  Future<int?> getRoleId() async => _prefs.getInt(_kUserRoleKey);

  @override
  void setToken({required String token}) => _prefs.setString(_kTokenKey, token);

  @override
  void setRefreshToken({required String token}) =>
      _prefs.setString(_kRefreshTokenKey, token);

  @override
  void setUserId({required int userId}) => _prefs.setInt(_kUserIdKey, userId);

  @override
  void setRole({required int id}) => _prefs.setInt(_kUserRoleKey, id);

  @override
  void setSession({required String token, int? userId}) {
    _prefs.setString(_kTokenKey, token);
    if (userId != null) _prefs.setInt(_kUserIdKey, userId);
  }

  @override
  void removeSession() {
    _prefs.remove(_kTokenKey);
    _prefs.remove(_kUserIdKey);
    _prefs.remove(_kUserRoleKey);
    _prefs.remove(_kRefreshTokenKey);
  }

  // 👇 Language methods
  @override
  String? getLanguage() => _prefs.getString(_kLanguageKey);

  @override
  void setLanguage({required String languageCode}) =>
      _prefs.setString(_kLanguageKey, languageCode);

  // -----------------------
  // Notification Preferences
  // -----------------------
  @override
  Future<bool?> getBookingNotification() async =>
      _prefs.getBool(_kBookingNotificationKey) ?? true;

  @override
  Future<void> setBookingNotification(bool value) async =>
      await _prefs.setBool(_kBookingNotificationKey, value);

  @override
  Future<bool?> getMessageNotification() async =>
      _prefs.getBool(_kMessageNotificationKey) ?? true;

  @override
  Future<void> setMessageNotification(bool value) async =>
      await _prefs.setBool(_kMessageNotificationKey, value);

  @override
  Future<bool?> getSoundEnabled() async =>
      _prefs.getBool(_kSoundEnabledKey) ?? true;

  @override
  Future<void> setSoundEnabled(bool value) async =>
      await _prefs.setBool(_kSoundEnabledKey, value);
}
