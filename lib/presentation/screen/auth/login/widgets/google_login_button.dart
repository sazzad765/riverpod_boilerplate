import 'package:flutter/material.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';

class GoogleLoginButton extends StatelessWidget {
  const GoogleLoginButton({super.key, this.onPressed});

  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    final lang = AppLocalizations.of(context);
    final theme = context.theme;
    return OutlinedButton.icon(
      icon: const Icon(Icons.g_mobiledata, color: Colors.red, size: 28),
      label: Text(
        lang?.loginWithGoogle ?? '',
        style: theme.textTheme.titleSmall?.copyWith(),
      ),
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Colors.black12),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: onPressed,
    );
  }
}
