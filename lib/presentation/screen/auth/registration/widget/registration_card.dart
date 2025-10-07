import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/enum/otp_type.dart';
import 'package:service_app/presentation/screen/auth/login/widgets/google_login_button.dart';
import 'package:service_app/presentation/screen/auth/login/widgets/login_text_field.dart';
import 'package:service_app/presentation/screen/auth/provider/auth_provider.dart';
import 'package:service_app/presentation/utils/app_route/app_route.gr.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_toast.dart';

class RegistrationCard extends StatefulWidget {
  const RegistrationCard({super.key});

  @override
  State<RegistrationCard> createState() => _RegistrationCardState();
}

class _RegistrationCardState extends State<RegistrationCard> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  Future<BaseResponse>? _future;

  Future<void> registration() async {
    final provider = context.read<AuthProvider>();
    if (_formKey.currentState!.validate()) {
      _future = provider.registration(
        firstName: _firstNameController.text,
        lastName: _lastNameController.text,
        email: _emailController.text,
        password: _passwordController.text,
      );
      final result = await _future;
      if (!mounted) return;

      if (result?.success == true) {
        context.router.push(
          OtpRoute(type: OtpType.registration, email: _emailController.text),
        );
      } else {
        CustomToast.error(
          msg: result?.error ?? 'An unknown registration error occurred.',
        );
      }
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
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
                lang?.registration ?? '',
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 20),
              LoginTextField(
                controller: _firstNameController,
                label: lang?.email ?? '',
                hint: "",
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return lang?.usernameRequired ?? '';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              LoginTextField(
                controller: _lastNameController,
                label: lang?.email ?? '',
                hint: "",
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return lang?.usernameRequired ?? '';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              LoginTextField(
                controller: _emailController,
                label: lang?.email ?? '',
                hint: "",
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return lang?.usernameRequired ?? '';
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
                child: FutureBuilder(
                  future: _future,
                  builder: (context, snapshot) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: registration,
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: AppColors.gradientPrimary,
                          ),
                          borderRadius: BorderRadius.all(Radius.circular(12)),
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
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
