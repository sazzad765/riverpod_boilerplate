abstract class SharePref {
  String? get getToken;

  int? get getUserId;

  ({int? userId, String? userName, String? name})? get getUser;

  List<int> get getRoles;

  void setToken({required String token});

  void setRefreshToken({required String token});

  void setUserId({required int userId});

  void setRoles({required List<int> roles});

  void setSession({
    required String token,
    required String refreshToken,
    required int userId,
    required int role,
    required String userName,
    required String name,
    required List<int> roles,
  });

  Future<void> removeSession();

  String? getLanguage();

  void setLanguage({required String languageCode});

  void setCenterId(int id);

  int? get getCenterId;
}
