import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:service_app/firebase_options.dart';
import 'package:service_app/injection_container.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/screen/auth/provider/auth_provider.dart';
import 'package:service_app/presentation/screen/home/provider/home_provider.dart';
import 'package:service_app/presentation/screen/profile/provider/profile_provider.dart';
import 'package:service_app/presentation/screen/service_companys/provider/service_provider.dart';
import 'package:service_app/presentation/service/locale_provider.dart';
import 'package:service_app/presentation/utils/app_route/app_route.dart';
import 'package:service_app/presentation/utils/theme/theme_data.dart';
import 'package:provider/provider.dart';
import 'package:service_app/presentation/widget/custom_toast.dart';
import 'package:service_app/service/notification_service.dart';

final appRouter = AppRouter();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await injectableConfig();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  await NotificationService.initialize();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      CustomToast.init();
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),

        ChangeNotifierProxyProvider<AuthProvider, ProfileProvider>(
          create: (context) =>
              ProfileProvider(authProvider: context.read<AuthProvider>()),
          update: (_, hotel, previous) => previous!,
        ),

        ChangeNotifierProvider(create: (context) => HomeProvider()),
        ChangeNotifierProvider(create: (context) => ServiceProvider()),
      ],
      child: ChangeNotifierProvider(
        create: (context) => LocaleProvider()..loadSavedLocale(),
        child: Consumer<LocaleProvider>(
          builder: (context, value, child) {
            return MaterialApp.router(
              builder: FToastBuilder(),
              debugShowCheckedModeBanner: false,
              title: 'Servi',
              theme: lightTheme,
              // darkTheme: darkTheme,
              routerConfig: appRouter.config(),
              locale: value.locale,
              localizationsDelegates: [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: [Locale('en'), Locale('ar')],
            );
          },
        ),
      ),
    );
  }
}
