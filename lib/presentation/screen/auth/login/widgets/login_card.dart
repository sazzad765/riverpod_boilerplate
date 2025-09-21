import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/screen/auth/login/widgets/google_login_button.dart';
import 'package:service_app/presentation/screen/auth/login/widgets/login_text_field.dart';
import 'package:service_app/presentation/utils/app_route/app_route.dart';
import 'package:service_app/presentation/utils/app_route/app_route.gr.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';

class LoginCard extends StatelessWidget {
  const LoginCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final lang = AppLocalizations.of(context);
    return Card(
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
            GoogleLoginButton(),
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
            LoginTextField(label: lang?.username ?? '', hint: ""),
            const SizedBox(height: 16),
            LoginTextField(
              label: lang?.password ?? '',
              hint: "****",
              obscureText: true,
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
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  context.router.pushAndPopUntil(
                    MainRoute(),
                    predicate: (route) => false,
                  );
                },
                child: Ink(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: AppColors.gradientPrimary),
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  child: Container(
                    alignment: Alignment.center,
                    child: Text(
                      lang?.login ?? '',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
