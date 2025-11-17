import 'package:auto_route/auto_route.dart';

import 'app_route.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends RootStackRouter {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String main = '/main';
  static const String registration = '/registration';
  static const String home = '/home';
  static const String otp = '/otp';
  static const String forgetPassword = '/forgetPassword';
  static const String profile = '/profile';
  static const String serviceCompanies = '/serviceCompanies';
  static const String subServices = '/subServices';
  static const String companyDetails = '/companyDetails';
  static const String booking = '/booking';
  static const String bookingSuccess = '/bookingSuccess';
  static const String favorite = '/favorite';
  static const String content = '/content';

  @override
  List<AutoRoute> get routes => [
    AutoRoute(path: splash, page: SplashRoute.page, initial: true),
    AutoRoute(path: login, page: LoginRoute.page),
    AutoRoute(path: main, page: MainRoute.page),
    AutoRoute(path: forgetPassword, page: ForgetPasswordRoute.page),
    AutoRoute(path: otp, page: OtpRoute.page),
    AutoRoute(path: registration, page: RegistrationRoute.page),
    AutoRoute(path: home, page: HomeRoute.page),
    AutoRoute(path: serviceCompanies, page: ServiceCompaniesRoute.page),
    AutoRoute(path: subServices, page: SubServiceRoute.page),
    AutoRoute(path: profile, page: ProfileRoute.page),
    AutoRoute(path: companyDetails, page: CompanyDetailsRoute.page),
    AutoRoute(path: booking, page: BookingRoute.page),
    AutoRoute(path: bookingSuccess, page: BookingSuccessRoute.page),
    AutoRoute(path: favorite, page: FavoritesRoute.page),
    AutoRoute(path: content, page: ContentRoute.page),
  ];
}
