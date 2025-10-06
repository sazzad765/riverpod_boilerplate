// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get login => 'Login';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get loginWithGoogle => 'Login with Google';

  @override
  String get service => 'Service';

  @override
  String get usernameRequired => 'usernameRequired';

  @override
  String get passwordRequired => 'passwordRequired';
}
