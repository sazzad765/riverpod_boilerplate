abstract class SharePref {
  Future<String?> getToken();

  Future<int?> getUserId();

  Future<int?> getRoleId();

  void setToken({required String token});

  void setRole({required int id});

  void setRefreshToken({required String token});

  void setUserId({required int userId});

  void setSession({required String token, int? userId});

  Future<void> removeSession();

  // For language preference
  String? getLanguage();

  void setLanguage({required String languageCode});

  // Notification Preferences
  Future<Set<String>> getEnabledTopics();
  Future<void> setEnabledTopics(Set<String> topics);
  Future<bool?> getSoundEnabled();
  Future<void> setSoundEnabled(bool value);
}
