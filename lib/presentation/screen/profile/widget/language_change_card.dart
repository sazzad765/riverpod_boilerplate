import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/service/locale_notifier.dart';
import 'package:service_app/presentation/widget/custom_dialog.dart';

class LanguageChangeCard extends ConsumerWidget {
  const LanguageChangeCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final lang = AppLocalizations.of(context)!;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: CustomDialog(
        title: lang.changeLanguage,
        content: SingleChildScrollView(
          child: RadioGroup(
            onChanged: (value) {
              ref
                  .read(localeProvider.notifier)
                  .setLocale(Locale(value ?? 'en'));
            },
            groupValue: locale.languageCode,
            child: Column(
              children: [
                RadioListTile(title: Text('English'), value: 'en'),
                RadioListTile(title: Text('عربي'), value: 'ar'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
