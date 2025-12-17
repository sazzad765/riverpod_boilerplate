import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:service_app/domain/model/base_response.dart';
import 'package:service_app/presentation/enum/otp_type.dart';
import 'package:service_app/presentation/screen/auth/provider/auth_notifier.dart';
import 'package:service_app/presentation/utils/app_route/app_route.gr.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_back_button.dart';
import 'package:service_app/presentation/widget/custom_button.dart';
import 'package:service_app/presentation/widget/custom_card.dart';
import 'package:service_app/presentation/widget/custom_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinput/pinput.dart';
import 'package:smart_auth/smart_auth.dart';

@RoutePage()
class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key, required this.type, this.redirectToken});

  final OtpType type;
  final String? redirectToken;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  Future<BaseResponse>? _future;
  final _formKey = GlobalKey<FormState>();
  final smartAuth = SmartAuth.instance;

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
          redirectToken: widget.redirectToken ?? '',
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
    getAppSignature();
    smsRetriever();
    // startCountDown();
  }

  void getAppSignature() async {
    final res = await smartAuth.getAppSignature();
    debugPrint('Signature: $res');
  }

  Future<void> smsRetriever() async {
    debugPrint('smsRetriever: start');

    final res = await smartAuth.getSmsWithUserConsentApi(
      matcher: r'[0-9]{4,6}',
      senderPhoneNumber: "29958",
    );

    if (!mounted) return;

    if (res.hasData) {
      final code = res.data?.code;
      debugPrint("OTP retrieved: $code");

      if (code != null) {
        pinController.text = code;
        pinController.selection = TextSelection.fromPosition(
          TextPosition(offset: pinController.text.length),
        );
      }
    } else {
      debugPrint("smsRetriever failed → ${res.error}");
    }
  }

  @override
  void dispose() {
    smartAuth.removeSmsRetrieverApiListener();

    // timer?.cancel();
    pinController.dispose();
    focusNode.dispose();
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

                  const SizedBox(height: 32),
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
                    "POS Sale",
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  // const SizedBox(height: 6),
                  // const Text(
                  //   "Sell your service easily",
                  //   style: TextStyle(fontSize: 14, color: Colors.black54),
                  // ),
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
                          "A 6 digit OTP send to your number, please submit to continue.",
                          style: theme.textTheme.titleSmall,
                        ),
                        SizedBox(height: 16),
                        Align(
                          alignment: Alignment.topCenter,
                          child: Pinput(
                            enableInteractiveSelection: true,
                            autofillHints: const [AutofillHints.oneTimeCode],
                            length: 6,
                            autofocus: true,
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
                        SizedBox(height: 32),
                        Consumer(
                          builder: (context, ref, child) {
                            final authNotifier = ref.read(
                              authProvider.notifier,
                            );
                            return FutureBuilder(
                              future: _future,
                              builder: (context, snapshot) {
                                return CustomButton(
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
                                  label: 'Submit',
                                  isLoading:
                                      snapshot.connectionState ==
                                      ConnectionState.waiting,
                                );
                              },
                            );
                          },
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
