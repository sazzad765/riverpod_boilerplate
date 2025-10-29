import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/presentation/enum/otp_type.dart';
import 'package:service_app/presentation/screen/auth/provider/auth_notifier.dart';
import 'package:service_app/presentation/utils/app_route/app_route.gr.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_back_button.dart';
import 'package:service_app/presentation/widget/custom_card.dart';
import 'package:service_app/presentation/widget/custom_toast.dart';
import 'package:pinput/pinput.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

@RoutePage()
class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key, required this.type, this.email});

  final OtpType type;
  final String? email;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  Future<BaseResponse>? _future;
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController pinController;
  late final FocusNode focusNode;
  int remainingSeconds = 30;
  Timer? timer;

  void startCountDown() {
    if (timer != null && timer!.isActive) {
      timer!.cancel();
    }
    remainingSeconds = 30;
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds <= 0) {
        timer.cancel();
      } else {
        setState(() {
          remainingSeconds--;
        });
      }
    });
  }

  void loginOtp(AuthNotifier authNotifier) async {
    FocusManager.instance.primaryFocus?.unfocus();

    if (_formKey.currentState!.validate()) {
      setState(() {
        _future = authNotifier.otpVerification(
          email: widget.email ?? '',
          code: pinController.text,
        );
      });
      final result = await _future;
      if (!mounted) return;

      if (result?.status == true) {
        context.router.pushAndPopUntil(
          MainRoute(),
          predicate: (route) => false,
        );
      } else {
        CustomToast.error(
          msg: result?.message ?? 'An unknown login error occurred.',
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    pinController = TextEditingController();
    focusNode = FocusNode();
    startCountDown();
  }

  @override
  void dispose() {
    timer?.cancel();

    SystemChannels.textInput.invokeMethod('TextInput.hide');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final focusedBorderColor = theme.colorScheme.secondary;
    const fillColor = Colors.transparent;
    final borderColor = theme.colorScheme.outline;

    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: theme.textTheme.headlineLarge?.copyWith(
        color: theme.colorScheme.secondary,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: borderColor),
      ),
    );
    return Scaffold(
      body: Container(
        height: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF3E7E9), Color(0xFFE3EEFF), Color(0xFFE7E9FF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: const CustomBackButton(),
                    ),
                  ),
                  Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.primary,
                          Color(0xFF6A29CC), //7E39B6FF
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.rocket_launch,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Services Platform",
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Book your service easily",
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  const SizedBox(height: 20),

                  CustomCard(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 32),
                    margin: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Verify OTP',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 24),
                        Text(
                          "A 6 digit OTP send to your email, please submit to continue.",
                          style: theme.textTheme.titleSmall,
                        ),
                        SizedBox(height: 16),
                        Align(
                          alignment: Alignment.topCenter,
                          child: Pinput(
                            length: 6,
                            controller: pinController,
                            focusNode: focusNode,
                            defaultPinTheme: defaultPinTheme,
                            separatorBuilder: (index) =>
                                const SizedBox(width: 8),
                            validator: (value) {
                              return value!.length >= 5
                                  ? null
                                  : 'Pin is incorrect';
                            },
                            hapticFeedbackType: HapticFeedbackType.lightImpact,
                            onCompleted: (pin) {
                              debugPrint('onCompleted: $pin');
                            },
                            onChanged: (value) {
                              debugPrint('onChanged: $value');
                            },
                            cursor: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(bottom: 9),
                                  width: 022,
                                  height: 1,
                                  color: focusedBorderColor,
                                ),
                              ],
                            ),
                            focusedPinTheme: defaultPinTheme.copyWith(
                              decoration: defaultPinTheme.decoration!.copyWith(
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: focusedBorderColor),
                              ),
                            ),
                            submittedPinTheme: defaultPinTheme.copyWith(
                              decoration: defaultPinTheme.decoration!.copyWith(
                                color: fillColor,
                                borderRadius: BorderRadius.circular(19),
                                border: Border.all(color: focusedBorderColor),
                              ),
                            ),
                            errorPinTheme: defaultPinTheme.copyBorderWith(
                              border: Border.all(
                                color: theme.colorScheme.error,
                              ),
                            ),
                          ),
                        ),
                        // Row(
                        //   crossAxisAlignment: CrossAxisAlignment.center,
                        //   children: [
                        //     Text(
                        //       "00 : ${remainingSeconds < 10 ? "0$remainingSeconds" : remainingSeconds}",
                        //       style: theme.textTheme.titleMedium,
                        //     ),
                        //     const Spacer(),
                        //     TextButton(
                        //       onPressed: () {
                        //         startCountDown();
                        //       },
                        //       child: Text(
                        //         "Resend OTP",
                        //         style: theme.textTheme.titleMedium?.copyWith(
                        //           color: theme.colorScheme.secondary,
                        //         ),
                        //       ),
                        //     ),
                        //   ],
                        // ),
                        SizedBox(height: 16),

                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: Consumer(
                            builder: (context, ref, child) {
                              final authNotifier = ref.read(
                                authProvider.notifier,
                              );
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
                                    onPressed:
                                        snapshot.connectionState ==
                                            ConnectionState.waiting
                                        ? null
                                        : () => switch (widget.type) {
                                            OtpType.login => loginOtp(
                                              authNotifier,
                                            ),
                                            OtpType.registration => loginOtp(
                                              authNotifier,
                                            ),
                                            OtpType.forgetPassword => () {},
                                          },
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
                                                'Submit',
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
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
