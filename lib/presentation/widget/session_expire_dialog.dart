import 'package:auto_route/auto_route.dart';
import 'package:service_app/domain/share_pref/shared_pref.dart';
import 'package:service_app/injection_container.dart';
import 'package:service_app/presentation/enum/button_type.dart';
import 'package:service_app/presentation/utils/app_route/app_route.gr.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';
import 'package:service_app/presentation/widget/custom_button.dart';
import 'package:service_app/presentation/widget/custom_dialog.dart';
import 'package:flutter/material.dart';

class SessionExpireDialog extends StatelessWidget {
  const SessionExpireDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return PopScope(
      canPop: false,
      child: CustomDialog(
        showCloseIcon: false,
        padding: EdgeInsets.all(16),
        content: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 150,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Warning',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'You are going to logout automatically.\nPlease login again',
                      style: theme.textTheme.titleSmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              CustomButton.small(
                type: ButtonType.outlined,
                label: 'Okay',
                onPressed: () {
                  getIt.get<SharePref>().removeSession();
                  context.router.pushAndPopUntil(
                    LoginRoute(),
                    predicate: (route) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
