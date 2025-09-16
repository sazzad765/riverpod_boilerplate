import 'package:service_app/data/shared_pref/shared_pref_impl.dart';
import 'package:service_app/domain/share_pref/shared_pref.dart';
import 'package:service_app/injection_container.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> setupStorage() async {
  final prefs = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharePref>(() => SharePrefImpl(prefs));
}
