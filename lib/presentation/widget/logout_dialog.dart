import 'package:service_app/presentation/enum/button_type.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';
import 'package:service_app/presentation/widget/custom_button.dart';
import 'package:service_app/presentation/widget/custom_dialog.dart';
import 'package:flutter/material.dart';

class LogoutDialog extends StatelessWidget {
  const LogoutDialog({super.key, this.onLogout});

  final void Function()? onLogout;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return CustomDialog(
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
                    'Are you sure?',
                    style: theme.textTheme.titleMedium?.copyWith(fontSize: 18),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Do you want to logout',
                    style: theme.textTheme.titleSmall,
                  ),
                ],
              ),
            ),
            CustomButton.small(label: 'Yes', onPressed: onLogout),
            SizedBox(height: 8),
            CustomButton.small(
              type: ButtonType.outlined,
              label: 'No',
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
