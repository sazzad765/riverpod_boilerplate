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
  String get registration => 'Registration';

  @override
  String get email => 'Email';

  @override
  String get mobile => 'Mobile';

  @override
  String get empty => 'Field can\'t be empty';

  @override
  String get firstName => 'First Name';

  @override
  String get lastName => 'Last Name';

  @override
  String get password => 'Password';

  @override
  String get loginWithGoogle => 'Login with Google';

  @override
  String get service => 'Service';

  @override
  String get emailRequired => 'Email can not be empty';

  @override
  String get passwordRequired => 'Password can not be empty';

  @override
  String get firstNameRequired => 'First Name can not be empty';

  @override
  String get lastNameRequired => 'Last Name can not be empty';

  @override
  String get registerButtonText => 'Don\'t have an account? Register';
}
