import 'package:flutter/material.dart';
import 'package:service_app/domain/share_pref/shared_pref.dart';
import 'package:service_app/injection_container.dart';

class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('en');

  LocaleProvider();

  Locale get locale => _locale;

  final sharePref = getIt.get<SharePref>();

  void loadSavedLocale() {
    final code = sharePref.getLanguage();
    if (code != null) _locale = Locale(code);
    notifyListeners();
  }

  void setLocale(Locale locale) {
    _locale = locale;
    sharePref.setLanguage(languageCode: locale.languageCode);
    notifyListeners();
  }
}
