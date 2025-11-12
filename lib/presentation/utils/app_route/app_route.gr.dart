// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i15;
import 'package:flutter/material.dart' as _i16;
import 'package:service_app/domain/model/booking/booking.dart' as _i17;
import 'package:service_app/presentation/enum/otp_type.dart' as _i18;
import 'package:service_app/presentation/screen/auth/forgetPassword/forget_password_screen.dart'
    as _i5;
import 'package:service_app/presentation/screen/auth/login/login_screen.dart'
    as _i7;
import 'package:service_app/presentation/screen/auth/otp/otp_screen.dart'
    as _i9;
import 'package:service_app/presentation/screen/auth/registration/registration_screen.dart'
    as _i11;
import 'package:service_app/presentation/screen/booking/booking_screen.dart'
    as _i1;
import 'package:service_app/presentation/screen/booking/widget/booking_success_screen.dart'
    as _i2;
import 'package:service_app/presentation/screen/company_details/company_details_screen.dart'
    as _i3;
import 'package:service_app/presentation/screen/favorites/favorites_screen.dart'
    as _i4;
import 'package:service_app/presentation/screen/home/home_screen.dart' as _i6;
import 'package:service_app/presentation/screen/main/main_screen.dart' as _i8;
import 'package:service_app/presentation/screen/profile/profile_screen.dart'
    as _i10;
import 'package:service_app/presentation/screen/service_companys/service_companies_screen.dart'
    as _i12;
import 'package:service_app/presentation/screen/splash/splash_screen.dart'
    as _i13;
import 'package:service_app/presentation/screen/sub_service/sub_service_screen.dart'
    as _i14;

/// generated route for
/// [_i1.BookingScreen]
class BookingRoute extends _i15.PageRouteInfo<BookingRouteArgs> {
  BookingRoute({
    _i16.Key? key,
    required int id,
    List<_i15.PageRouteInfo>? children,
  }) : super(
         BookingRoute.name,
         args: BookingRouteArgs(key: key, id: id),
         initialChildren: children,
       );

  static const String name = 'BookingRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BookingRouteArgs>();
      return _i1.BookingScreen(key: args.key, id: args.id);
    },
  );
}

class BookingRouteArgs {
  const BookingRouteArgs({this.key, required this.id});

  final _i16.Key? key;

  final int id;

  @override
  String toString() {
    return 'BookingRouteArgs{key: $key, id: $id}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BookingRouteArgs) return false;
    return key == other.key && id == other.id;
  }

  @override
  int get hashCode => key.hashCode ^ id.hashCode;
}

/// generated route for
/// [_i2.BookingSuccessScreen]
class BookingSuccessRoute extends _i15.PageRouteInfo<BookingSuccessRouteArgs> {
  BookingSuccessRoute({
    _i16.Key? key,
    required _i17.Booking booking,
    List<_i15.PageRouteInfo>? children,
  }) : super(
         BookingSuccessRoute.name,
         args: BookingSuccessRouteArgs(key: key, booking: booking),
         initialChildren: children,
       );

  static const String name = 'BookingSuccessRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BookingSuccessRouteArgs>();
      return _i2.BookingSuccessScreen(key: args.key, booking: args.booking);
    },
  );
}

class BookingSuccessRouteArgs {
  const BookingSuccessRouteArgs({this.key, required this.booking});

  final _i16.Key? key;

  final _i17.Booking booking;

  @override
  String toString() {
    return 'BookingSuccessRouteArgs{key: $key, booking: $booking}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BookingSuccessRouteArgs) return false;
    return key == other.key && booking == other.booking;
  }

  @override
  int get hashCode => key.hashCode ^ booking.hashCode;
}

/// generated route for
/// [_i3.CompanyDetailsScreen]
class CompanyDetailsRoute extends _i15.PageRouteInfo<CompanyDetailsRouteArgs> {
  CompanyDetailsRoute({
    _i16.Key? key,
    required int id,
    List<_i15.PageRouteInfo>? children,
  }) : super(
         CompanyDetailsRoute.name,
         args: CompanyDetailsRouteArgs(key: key, id: id),
         initialChildren: children,
       );

  static const String name = 'CompanyDetailsRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CompanyDetailsRouteArgs>();
      return _i3.CompanyDetailsScreen(key: args.key, id: args.id);
    },
  );
}

class CompanyDetailsRouteArgs {
  const CompanyDetailsRouteArgs({this.key, required this.id});

  final _i16.Key? key;

  final int id;

  @override
  String toString() {
    return 'CompanyDetailsRouteArgs{key: $key, id: $id}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CompanyDetailsRouteArgs) return false;
    return key == other.key && id == other.id;
  }

  @override
  int get hashCode => key.hashCode ^ id.hashCode;
}

/// generated route for
/// [_i4.FavoritesScreen]
class FavoritesRoute extends _i15.PageRouteInfo<void> {
  const FavoritesRoute({List<_i15.PageRouteInfo>? children})
    : super(FavoritesRoute.name, initialChildren: children);

  static const String name = 'FavoritesRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i4.FavoritesScreen();
    },
  );
}

/// generated route for
/// [_i5.ForgetPasswordScreen]
class ForgetPasswordRoute extends _i15.PageRouteInfo<void> {
  const ForgetPasswordRoute({List<_i15.PageRouteInfo>? children})
    : super(ForgetPasswordRoute.name, initialChildren: children);

  static const String name = 'ForgetPasswordRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i5.ForgetPasswordScreen();
    },
  );
}

/// generated route for
/// [_i6.HomeScreen]
class HomeRoute extends _i15.PageRouteInfo<void> {
  const HomeRoute({List<_i15.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i6.HomeScreen();
    },
  );
}

/// generated route for
/// [_i7.LoginScreen]
class LoginRoute extends _i15.PageRouteInfo<LoginRouteArgs> {
  LoginRoute({
    _i16.Key? key,
    bool isPopUp = false,
    List<_i15.PageRouteInfo>? children,
  }) : super(
         LoginRoute.name,
         args: LoginRouteArgs(key: key, isPopUp: isPopUp),
         initialChildren: children,
       );

  static const String name = 'LoginRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<LoginRouteArgs>(
        orElse: () => const LoginRouteArgs(),
      );
      return _i7.LoginScreen(key: args.key, isPopUp: args.isPopUp);
    },
  );
}

class LoginRouteArgs {
  const LoginRouteArgs({this.key, this.isPopUp = false});

  final _i16.Key? key;

  final bool isPopUp;

  @override
  String toString() {
    return 'LoginRouteArgs{key: $key, isPopUp: $isPopUp}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! LoginRouteArgs) return false;
    return key == other.key && isPopUp == other.isPopUp;
  }

  @override
  int get hashCode => key.hashCode ^ isPopUp.hashCode;
}

/// generated route for
/// [_i8.MainScreen]
class MainRoute extends _i15.PageRouteInfo<MainRouteArgs> {
  MainRoute({_i16.Key? key, int? index, List<_i15.PageRouteInfo>? children})
    : super(
        MainRoute.name,
        args: MainRouteArgs(key: key, index: index),
        initialChildren: children,
      );

  static const String name = 'MainRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MainRouteArgs>(
        orElse: () => const MainRouteArgs(),
      );
      return _i8.MainScreen(key: args.key, index: args.index);
    },
  );
}

class MainRouteArgs {
  const MainRouteArgs({this.key, this.index});

  final _i16.Key? key;

  final int? index;

  @override
  String toString() {
    return 'MainRouteArgs{key: $key, index: $index}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MainRouteArgs) return false;
    return key == other.key && index == other.index;
  }

  @override
  int get hashCode => key.hashCode ^ index.hashCode;
}

/// generated route for
/// [_i9.OtpScreen]
class OtpRoute extends _i15.PageRouteInfo<OtpRouteArgs> {
  OtpRoute({
    _i16.Key? key,
    required _i18.OtpType type,
    String? email,
    List<_i15.PageRouteInfo>? children,
  }) : super(
         OtpRoute.name,
         args: OtpRouteArgs(key: key, type: type, email: email),
         initialChildren: children,
       );

  static const String name = 'OtpRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OtpRouteArgs>();
      return _i9.OtpScreen(key: args.key, type: args.type, email: args.email);
    },
  );
}

class OtpRouteArgs {
  const OtpRouteArgs({this.key, required this.type, this.email});

  final _i16.Key? key;

  final _i18.OtpType type;

  final String? email;

  @override
  String toString() {
    return 'OtpRouteArgs{key: $key, type: $type, email: $email}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OtpRouteArgs) return false;
    return key == other.key && type == other.type && email == other.email;
  }

  @override
  int get hashCode => key.hashCode ^ type.hashCode ^ email.hashCode;
}

/// generated route for
/// [_i10.ProfileScreen]
class ProfileRoute extends _i15.PageRouteInfo<void> {
  const ProfileRoute({List<_i15.PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i10.ProfileScreen();
    },
  );
}

/// generated route for
/// [_i11.RegistrationScreen]
class RegistrationRoute extends _i15.PageRouteInfo<void> {
  const RegistrationRoute({List<_i15.PageRouteInfo>? children})
    : super(RegistrationRoute.name, initialChildren: children);

  static const String name = 'RegistrationRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i11.RegistrationScreen();
    },
  );
}

/// generated route for
/// [_i12.ServiceCompaniesScreen]
class ServiceCompaniesRoute
    extends _i15.PageRouteInfo<ServiceCompaniesRouteArgs> {
  ServiceCompaniesRoute({
    _i16.Key? key,
    required int id,
    required String title,
    List<_i15.PageRouteInfo>? children,
  }) : super(
         ServiceCompaniesRoute.name,
         args: ServiceCompaniesRouteArgs(key: key, id: id, title: title),
         initialChildren: children,
       );

  static const String name = 'ServiceCompaniesRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ServiceCompaniesRouteArgs>();
      return _i12.ServiceCompaniesScreen(
        key: args.key,
        id: args.id,
        title: args.title,
      );
    },
  );
}

class ServiceCompaniesRouteArgs {
  const ServiceCompaniesRouteArgs({
    this.key,
    required this.id,
    required this.title,
  });

  final _i16.Key? key;

  final int id;

  final String title;

  @override
  String toString() {
    return 'ServiceCompaniesRouteArgs{key: $key, id: $id, title: $title}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServiceCompaniesRouteArgs) return false;
    return key == other.key && id == other.id && title == other.title;
  }

  @override
  int get hashCode => key.hashCode ^ id.hashCode ^ title.hashCode;
}

/// generated route for
/// [_i13.SplashScreen]
class SplashRoute extends _i15.PageRouteInfo<void> {
  const SplashRoute({List<_i15.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i13.SplashScreen();
    },
  );
}

/// generated route for
/// [_i14.SubServiceScreen]
class SubServiceRoute extends _i15.PageRouteInfo<SubServiceRouteArgs> {
  SubServiceRoute({_i16.Key? key, int? id, List<_i15.PageRouteInfo>? children})
    : super(
        SubServiceRoute.name,
        args: SubServiceRouteArgs(key: key, id: id),
        initialChildren: children,
      );

  static const String name = 'SubServiceRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SubServiceRouteArgs>(
        orElse: () => const SubServiceRouteArgs(),
      );
      return _i14.SubServiceScreen(key: args.key, id: args.id);
    },
  );
}

class SubServiceRouteArgs {
  const SubServiceRouteArgs({this.key, this.id});

  final _i16.Key? key;

  final int? id;

  @override
  String toString() {
    return 'SubServiceRouteArgs{key: $key, id: $id}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SubServiceRouteArgs) return false;
    return key == other.key && id == other.id;
  }

  @override
  int get hashCode => key.hashCode ^ id.hashCode;
}
