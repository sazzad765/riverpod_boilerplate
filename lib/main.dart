import 'package:flutter/material.dart';
import 'package:service_app/injection_container.dart';
import 'package:service_app/presentation/screen/auth/provider/auth_provider.dart';
import 'package:service_app/presentation/screen/home/provider/home_provider.dart';
import 'package:service_app/presentation/screen/profile/provider/profile_provider.dart';
import 'package:service_app/presentation/utils/app_route/app_route.dart';
import 'package:service_app/presentation/utils/theme/theme_data.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await injectableConfig();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => ProfileProvider()),
        ChangeNotifierProvider(create: (context) => HomeProvider()),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: '100 Takar Shikkha',
        theme: lightTheme,
        // darkTheme: darkTheme,
        routerConfig: _appRouter.config(),
      ),
    );
  }
}
