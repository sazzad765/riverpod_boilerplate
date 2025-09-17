// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i7;
import 'package:flutter/material.dart' as _i8;
import 'package:service_app/presentation/enum/otp_type.dart' as _i9;
import 'package:service_app/presentation/screen/auth/forgetPassword/forget_password_screen.dart'
    as _i1;
import 'package:service_app/presentation/screen/auth/login/login_screen.dart'
    as _i3;
import 'package:service_app/presentation/screen/auth/otp/otp_screen.dart'
    as _i4;
import 'package:service_app/presentation/screen/auth/registration/registration_screen.dart'
    as _i5;
import 'package:service_app/presentation/screen/home/home_screen.dart' as _i2;
import 'package:service_app/presentation/screen/splash/splash_screen.dart'
    as _i6;
import 'package:service_app/presentation/screen/main/main_screen.dart' as _i6;

/// generated route for
/// [_i1.ForgetPasswordScreen]
class ForgetPasswordRoute extends _i7.PageRouteInfo<void> {
  const ForgetPasswordRoute({List<_i7.PageRouteInfo>? children})
    : super(ForgetPasswordRoute.name, initialChildren: children);

  static const String name = 'ForgetPasswordRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i1.ForgetPasswordScreen();
    },
  );
}

/// generated route for
/// [_i2.HomeScreen]
class HomeRoute extends _i7.PageRouteInfo<void> {
  const HomeRoute({List<_i7.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i2.HomeScreen();
    },
  );
}

/// generated route for
/// [_i3.LoginScreen]
class LoginRoute extends _i7.PageRouteInfo<LoginRouteArgs> {
  LoginRoute({
    _i8.Key? key,
    bool isPopUp = false,
    List<_i7.PageRouteInfo>? children,
  }) : super(
         LoginRoute.name,
         args: LoginRouteArgs(key: key, isPopUp: isPopUp),
         initialChildren: children,
       );

  static const String name = 'LoginRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<LoginRouteArgs>(
        orElse: () => const LoginRouteArgs(),
      );
      return _i3.LoginScreen(key: args.key, isPopUp: args.isPopUp);
    },
  );
}

class LoginRouteArgs {
  const LoginRouteArgs({this.key, this.isPopUp = false});

  final _i8.Key? key;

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
/// [_i4.OtpScreen]
class OtpRoute extends _i7.PageRouteInfo<OtpRouteArgs> {
  OtpRoute({
    _i8.Key? key,
    required _i9.OtpType type,
    required int userId,
    String? name,
    List<_i7.PageRouteInfo>? children,
  }) : super(
         OtpRoute.name,
         args: OtpRouteArgs(key: key, type: type, userId: userId, name: name),
         initialChildren: children,
       );

  static const String name = 'OtpRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OtpRouteArgs>();
      return _i4.OtpScreen(
        key: args.key,
        type: args.type,
        userId: args.userId,
        name: args.name,
      );
    },
  );
}

class OtpRouteArgs {
  const OtpRouteArgs({
    this.key,
    required this.type,
    required this.userId,
    this.name,
  });

  final _i8.Key? key;

  final _i9.OtpType type;

  final int userId;

  final String? name;

  @override
  String toString() {
    return 'OtpRouteArgs{key: $key, type: $type, userId: $userId, name: $name}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OtpRouteArgs) return false;
    return key == other.key &&
        type == other.type &&
        userId == other.userId &&
        name == other.name;
  }

  @override
  int get hashCode =>
      key.hashCode ^ type.hashCode ^ userId.hashCode ^ name.hashCode;
}

/// generated route for
/// [_i5.RegistrationScreen]
class RegistrationRoute extends _i7.PageRouteInfo<void> {
  const RegistrationRoute({List<_i7.PageRouteInfo>? children})
    : super(RegistrationRoute.name, initialChildren: children);

  static const String name = 'RegistrationRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i5.RegistrationScreen();
    },
  );
}

/// generated route for
/// [_i6.SplashScreen]
class SplashRoute extends _i7.PageRouteInfo<void> {
  const SplashRoute({List<_i7.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i6.SplashScreen();
    },
  );
}

class MainRoute extends _i7.PageRouteInfo<void> {
  const MainRoute({List<_i7.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'MainRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i6.MainScreen();
    },
  );
}
