import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';
import 'package:service_app/presentation/widget/custom_dialog.dart';

class ConfirmationDialog extends StatelessWidget {
  const ConfirmationDialog({
    super.key,
    this.onConfirm,
    required this.content,
    this.title,
  });

  final void Function()? onConfirm;
  final String content;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return CustomDialog(
      title: title ?? 'Confirmation',
      content: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              content,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: const ButtonStyle().copyWith(
                      backgroundColor: const WidgetStatePropertyAll(Colors.red),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'Cancel',
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onConfirm,
                    child: const Text('Confirm'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
