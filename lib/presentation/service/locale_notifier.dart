import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:service_app/domain/share_pref/shared_pref.dart';
import 'package:service_app/injection_container.dart';

part 'locale_notifier.g.dart';

@riverpod
class LocaleNotifier extends _$LocaleNotifier {
  @override
  Locale build() {
    // Initialize with saved locale if available
    final sharePref = getIt.get<SharePref>();
    final code = sharePref.getLanguage();
    return code != null ? Locale(code) : const Locale('en');
  }

  void setLocale(Locale locale) {
    state = locale; // update Riverpod state
    final sharePref = getIt.get<SharePref>();
    sharePref.setLanguage(languageCode: locale.languageCode);
  }
}
