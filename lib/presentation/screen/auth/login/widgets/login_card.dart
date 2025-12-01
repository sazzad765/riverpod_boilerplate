import 'dart:developer';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/enum/otp_type.dart';
import 'package:service_app/presentation/screen/auth/login/widgets/google_login_button.dart';
import 'package:service_app/presentation/screen/auth/login/widgets/login_text_field.dart';
import 'package:service_app/presentation/screen/auth/provider/auth_notifier.dart';
import 'package:service_app/presentation/utils/app_route/app_route.dart';
import 'package:service_app/presentation/utils/app_route/app_route.gr.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_toast.dart';

class LoginCard extends StatefulWidget {
  const LoginCard({super.key});

  @override
  State<LoginCard> createState() => _LoginCardState();
}

class _LoginCardState extends State<LoginCard> {
  final clientId =
      "1096695961262-magb43e7r1gjj1jpievi629h9jsb65jv.apps.googleusercontent.com";
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  Future<BaseResponse>? _future;
  Future<BaseResponse>? _futureGoogle;
  final GoogleSignIn signIn = GoogleSignIn.instance;

  Future<void> login(AuthNotifier provider) async {
    FocusManager.instance.primaryFocus?.unfocus();

    if (_formKey.currentState!.validate()) {
      setState(() {
        _future = provider.login(
          userName: _usernameController.text,
          password: _passwordController.text,
        );
      });
      final result = await _future;
      if (!mounted) return;

      if (result?.status == true) {
        context.router.push(
          OtpRoute(type: OtpType.login, email: _usernameController.text),
        );
      } else {
        CustomToast.error(
          msg: result?.error ?? 'An unknown login error occur`red.',
        );
      }
    }
  }

  void signInWithGoogle(AuthNotifier authNotifier) async {
    await signIn.initialize(serverClientId: clientId);
    await signIn
        .authenticate()
        .then((value) {
          log(value.toString());
          signInGoogle(authNotifier, value);
        })
        .onError((error, stackTrace) {
          log(error.toString());
          CustomToast.error(msg: error.toString());
        });
  }

  void signInGoogle(
    AuthNotifier authNotifier,
    GoogleSignInAccount value,
  ) async {
    FocusManager.instance.primaryFocus?.unfocus();

    setState(() {
      _futureGoogle = authNotifier.loginWithGoogle(
        firstName: value.displayName ?? '',
        lastName: '',
        email: value.email,
        googleId: value.id,
      );
    });
    final result = await _futureGoogle;
    if (!mounted) return;

    if (result?.status == true) {
      context.router.push(OtpRoute(type: OtpType.login, email: value.email));
    } else {
      CustomToast.error(
        msg: result?.error ?? 'An unknown login error occur`red.',
      );
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final lang = AppLocalizations.of(context);
    return Form(
      key: _formKey,
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        elevation: 30,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                lang?.login ?? '',
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 20),
              Consumer(
                builder: (context, ref, child) {
                  final authNotifier = ref.read(authProvider.notifier);
                  return FutureBuilder(
                    future: _futureGoogle,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return SizedBox(
                          height: 53,
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      return GoogleLoginButton(
                        onPressed: () => signInWithGoogle(authNotifier),
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: Divider(color: AppColors.divider)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text("OR", style: theme.textTheme.bodySmall),
                  ),
                  Expanded(child: Divider(color: AppColors.divider)),
                ],
              ),
              const SizedBox(height: 20),
              LoginTextField(
                controller: _usernameController,
                label: lang?.email ?? '',
                hint: "",
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return lang?.emailRequired ?? '';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              LoginTextField(
                controller: _passwordController,
                label: lang?.password ?? '',
                hint: "****",
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return lang?.passwordRequired ?? '';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text("For testing: admin / 1234"),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: Consumer(
                  builder: (context, ref, child) {
                    final authNotifier = ref.read(authProvider.notifier);
                    return FutureBuilder(
                      future: _future,
                      builder: (context, snapshot) {
                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () => login(authNotifier),
                          child: Ink(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: AppColors.gradientPrimary,
                              ),
                              borderRadius: BorderRadius.all(
                                Radius.circular(12),
                              ),
                            ),
                            child: Container(
                              alignment: Alignment.center,
                              child:
                                  snapshot.connectionState ==
                                      ConnectionState.waiting
                                  ? CircularProgressIndicator()
                                  : Text(
                                      lang?.login ?? '',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  context.router.pushPath(AppRouter.registration);
                },
                child: Text(
                  lang?.registerButtonText ?? "",
                  style: TextStyle(color: AppColors.primary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
