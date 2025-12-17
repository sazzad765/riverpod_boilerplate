import 'package:service_app/config/app_environment.dart';

class EnvironmentManager {
  static late AppEnvironment current;

  static void init(AppEnvironment env) {
    current = env;
  }
}
