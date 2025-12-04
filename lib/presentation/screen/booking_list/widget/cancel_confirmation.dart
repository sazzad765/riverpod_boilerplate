import 'package:flutter/material.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';
import 'package:service_app/presentation/widget/custom_dialog.dart';

class CancelConfirmation extends StatelessWidget {
  const CancelConfirmation({
    super.key,
    this.onConfirm,
    required this.content,
    required this.title,
  });

  final void Function()? onConfirm;
  final String content;
  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final lang = AppLocalizations.of(context)!;

    return CustomDialog(
      content: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              title,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(content, style: theme.textTheme.bodySmall),
            const SizedBox(height: 16),
            SizedBox(
              height: 40,
              width: double.infinity,
              child: ElevatedButton(
                style: const ButtonStyle().copyWith(
                  backgroundColor: const WidgetStatePropertyAll(Colors.red),
                ),
                onPressed: onConfirm,
                child: Text(lang.yes),
              ),
            ),

            SizedBox(
              height: 40,
              width: double.infinity,
              child: TextButton(
                style: const ButtonStyle().copyWith(
                  foregroundColor: const WidgetStatePropertyAll(Colors.black),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(lang.no),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
