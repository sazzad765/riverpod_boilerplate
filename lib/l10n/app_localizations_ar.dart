// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get email => 'اسم المستخدم';

  @override
  String get password => 'كلمة المرور';

  @override
  String get loginWithGoogle => 'Google تسجيل الدخول مع';

  @override
  String get service => 'Service';

  @override
  String get usernameRequired => 'usernameRequired';

  @override
  String get passwordRequired => 'passwordRequired';
}
