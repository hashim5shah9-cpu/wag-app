import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/main_navigation.dart';
import 'theme/app_theme.dart';

class WAGApp extends StatelessWidget {
  const WAGApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WAG IT Institute',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/home': (context) => const MainNavigation(),
      },
    );
  }
}
