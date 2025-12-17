// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i6;
import 'package:flutter/material.dart' as _i7;
import 'package:service_app/presentation/enum/otp_type.dart' as _i8;
import 'package:service_app/presentation/screen/auth/forgetPassword/forget_password_screen.dart'
    as _i1;
import 'package:service_app/presentation/screen/auth/login/login_screen.dart'
    as _i2;
import 'package:service_app/presentation/screen/auth/otp/otp_screen.dart'
    as _i4;
import 'package:service_app/presentation/screen/main/main_screen.dart' as _i3;
import 'package:service_app/presentation/screen/splash/splash_screen.dart'
    as _i5;

/// generated route for
/// [_i1.ForgetPasswordScreen]
class ForgetPasswordRoute extends _i6.PageRouteInfo<void> {
  const ForgetPasswordRoute({List<_i6.PageRouteInfo>? children})
    : super(ForgetPasswordRoute.name, initialChildren: children);

  static const String name = 'ForgetPasswordRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i1.ForgetPasswordScreen();
    },
  );
}

/// generated route for
/// [_i2.LoginScreen]
class LoginRoute extends _i6.PageRouteInfo<LoginRouteArgs> {
  LoginRoute({
    _i7.Key? key,
    bool isPopUp = false,
    List<_i6.PageRouteInfo>? children,
  }) : super(
         LoginRoute.name,
         args: LoginRouteArgs(key: key, isPopUp: isPopUp),
         initialChildren: children,
       );

  static const String name = 'LoginRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<LoginRouteArgs>(
        orElse: () => const LoginRouteArgs(),
      );
      return _i2.LoginScreen(key: args.key, isPopUp: args.isPopUp);
    },
  );
}

class LoginRouteArgs {
  const LoginRouteArgs({this.key, this.isPopUp = false});

  final _i7.Key? key;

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
/// [_i3.MainScreen]
class MainRoute extends _i6.PageRouteInfo<MainRouteArgs> {
  MainRoute({_i7.Key? key, int? index, List<_i6.PageRouteInfo>? children})
    : super(
        MainRoute.name,
        args: MainRouteArgs(key: key, index: index),
        initialChildren: children,
      );

  static const String name = 'MainRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MainRouteArgs>(
        orElse: () => const MainRouteArgs(),
      );
      return _i3.MainScreen(key: args.key, index: args.index);
    },
  );
}

class MainRouteArgs {
  const MainRouteArgs({this.key, this.index});

  final _i7.Key? key;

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
/// [_i4.OtpScreen]
class OtpRoute extends _i6.PageRouteInfo<OtpRouteArgs> {
  OtpRoute({
    _i7.Key? key,
    required _i8.OtpType type,
    String? redirectToken,
    List<_i6.PageRouteInfo>? children,
  }) : super(
         OtpRoute.name,
         args: OtpRouteArgs(key: key, type: type, redirectToken: redirectToken),
         initialChildren: children,
       );

  static const String name = 'OtpRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OtpRouteArgs>();
      return _i4.OtpScreen(
        key: args.key,
        type: args.type,
        redirectToken: args.redirectToken,
      );
    },
  );
}

class OtpRouteArgs {
  const OtpRouteArgs({this.key, required this.type, this.redirectToken});

  final _i7.Key? key;

  final _i8.OtpType type;

  final String? redirectToken;

  @override
  String toString() {
    return 'OtpRouteArgs{key: $key, type: $type, redirectToken: $redirectToken}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OtpRouteArgs) return false;
    return key == other.key &&
        type == other.type &&
        redirectToken == other.redirectToken;
  }

  @override
  int get hashCode => key.hashCode ^ type.hashCode ^ redirectToken.hashCode;
}

/// generated route for
/// [_i5.SplashScreen]
class SplashRoute extends _i6.PageRouteInfo<void> {
  const SplashRoute({List<_i6.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i5.SplashScreen();
    },
  );
}
