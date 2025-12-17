import 'package:service_app/config/app_environment.dart';
import 'package:service_app/config/environment_config.dart';
import 'package:service_app/presentation/utils/env/environment_manager.dart';

class ApiConfig {
  static final Map<AppEnvironment, EnvironmentConfig> _configs = {
    AppEnvironment.test: EnvironmentConfig(
      baseUrl: "https://salesforceapptest.banglalink.net/MonoBrandSales/api/",
    ),

    AppEnvironment.liveV1: EnvironmentConfig(
      baseUrl: "https://posnewcoapi.banglalink.net/monoBrandApi/api/",
    ),
  };

  static EnvironmentConfig get config => _configs[EnvironmentManager.current]!;

  static String get baseURL => config.baseUrl;

  // static String get imageURL => config.imageUrl;
}
