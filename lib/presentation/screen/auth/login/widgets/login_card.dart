import 'package:auto_route/auto_route.dart';
import 'package:service_app/domain/model/auth/login_response.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/enum/otp_type.dart';
import 'package:service_app/presentation/screen/auth/login/widgets/login_text_field.dart';
import 'package:service_app/presentation/screen/auth/provider/auth_notifier.dart';
import 'package:service_app/presentation/utils/app_route/app_route.gr.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_button.dart';
import 'package:service_app/presentation/widget/custom_toast.dart';
import 'package:service_app/presentation/widget/loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginCard extends ConsumerStatefulWidget {
  const LoginCard({super.key});

  @override
  ConsumerState<LoginCard> createState() => _LoginCardState();
}

class _LoginCardState extends ConsumerState<LoginCard> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  int? _centerInfo;
  Future<BaseResponse<dynamic>>? _future;

  Future<void> login(AuthNotifier provider) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (_formKey.currentState!.validate()) {
      setState(() {
        _future = provider.login(
          userName: _usernameController.text,
          password: _passwordController.text,
          centerId: _centerInfo ?? 0,
        );
      });
      final result = await _future;
      if (!mounted) return;

      if (result?.status == true) {
        context.router.push(
          OtpRoute(
            type: OtpType.login,
            redirectToken: result?.data?.token ?? '',
          ),
        );
      } else {
        CustomToast.error(
          msg: result?.error ?? 'An unknown login error occur`red.',
        );
      }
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
    final authNotifier = ref.read(authProvider.notifier);
    final authState = ref.watch(authProvider);
    return Form(
      key: _formKey,
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        elevation: 30,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Text(
                  lang?.login ?? '',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 20),
              LoginTextField(
                controller: _usernameController,
                label: 'UserName',
                hint: "",
                keyboardType: TextInputType.text,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return lang?.empty ?? '';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              LoginTextField(
                controller: _passwordController,
                label: lang?.password ?? '',
                hint: "********",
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

              Text(
                'Center Info',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FutureBuilder(
                  future: _future,
                  builder: (context, snapshot) {
                    return CustomButton(
                      isLoading:
                          snapshot.connectionState == ConnectionState.waiting,
                      onPressed: () => login(authNotifier),
                      label: lang?.login ?? '',
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              // TextButton(
              //   onPressed: () {
              //     context.router.pushPath(AppRouter.registration);
              //   },
              //   child: Text(
              //     lang?.registerButtonText ?? "",
              //     style: TextStyle(color: AppColors.primary),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
