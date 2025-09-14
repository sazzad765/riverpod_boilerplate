import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:service_app/presentation/enum/otp_type.dart';
import 'package:service_app/presentation/utils/app_route/app_route.gr.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';

class ForgetPasswordForm extends StatefulWidget {
  const ForgetPasswordForm({super.key});

  @override
  State<ForgetPasswordForm> createState() => _ForgetPasswordFormState();
}

class _ForgetPasswordFormState extends State<ForgetPasswordForm> {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return Form(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Container(
              //   height: 45,
              //   margin: const EdgeInsets.only(right: 10),
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(7),
              //     border: Border.all(
              //       color: theme.colorScheme.outline.withValues(alpha:0.1),
              //     ),
              //   ),
              //   child: CountryCodePicker(
              //     onChanged: (value) {},
              //     padding: EdgeInsets.zero,
              //     margin: const EdgeInsets.only(right: 10),
              //     flagWidth: 24,
              //     initialSelection: 'BD',
              //   ),
              // ),
              Expanded(
                child: TextFormField(
                  decoration: const InputDecoration(hintText: "Phone Number"),
                ),
              ),
            ],
          ),
          TextFormField(
            decoration: const InputDecoration(hintText: "New Password"),
            obscureText: true,
          ),
          TextFormField(
            decoration: const InputDecoration(hintText: "Re-type Password"),
            obscureText: true,
          ),
          SizedBox(
            width: double.maxFinite,
            child: ElevatedButton(
              onPressed: () {
                context.router.popAndPush(OtpRoute(
                  type: OtpType.forgetPassword,
                  userId: 0,
                ));
              },
              child: const Text("Submit"),
            ),
          ),
          Text(
            "By using our services, you are agreeing to our Terms & Policies.",
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.outline,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
