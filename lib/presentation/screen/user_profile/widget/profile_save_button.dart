import 'package:flutter/material.dart';
import 'package:service_app/presentation/utils/extension/context_extension.dart';

class ProfileSaveButton extends StatelessWidget {
  const ProfileSaveButton({
    super.key,

    this.onPressed,
  });


  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return Container(
      height: 80,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: theme.colorScheme.onSecondary,
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
            spreadRadius: 0,
          )
        ],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        child: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text('Save'),
        ),
      ),
    );
  }
}
