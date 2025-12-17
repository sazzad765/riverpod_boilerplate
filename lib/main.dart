import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:service_app/config/app_environment.dart';
import 'package:service_app/injection_container.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/service/locale_notifier.dart';
import 'package:service_app/presentation/utils/app_route/app_route.dart';
import 'package:service_app/presentation/utils/env/environment_manager.dart';
import 'package:service_app/presentation/utils/theme/theme_data.dart';
import 'package:service_app/presentation/widget/custom_toast.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final appRouter = AppRouter();

void main() async {
  EnvironmentManager.init(AppEnvironment.liveV1);
  WidgetsFlutterBinding.ensureInitialized();
  await injectableConfig();
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      CustomToast.init();
    });
  }

  @override
  Widget build(BuildContext context) {
    final locale = ref.watch(localeProvider);

    return MaterialApp.router(
      builder: FToastBuilder(),
      debugShowCheckedModeBanner: false,
      title: 'Servi',
      theme: lightTheme,
      // darkTheme: darkTheme,
      routerConfig: appRouter.config(),
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('ar')],
    );
  }
}
