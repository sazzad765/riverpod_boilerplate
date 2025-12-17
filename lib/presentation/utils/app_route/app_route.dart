import 'package:auto_route/auto_route.dart';

import 'app_route.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends RootStackRouter {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String main = '/main';
  static const String otp = '/otp';
  static const String forgetPassword = '/forgetPassword';

  @override
  List<AutoRoute> get routes => [
    AutoRoute(path: splash, page: SplashRoute.page, initial: true),
    AutoRoute(path: login, page: LoginRoute.page),
    AutoRoute(path: main, page: MainRoute.page),
    AutoRoute(path: forgetPassword, page: ForgetPasswordRoute.page),
    AutoRoute(path: otp, page: OtpRoute.page),
  ];
}
