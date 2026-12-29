import 'package:flutter/material.dart';
import 'package:flutter_workshop/features/home/views/home_view.dart';
import 'package:flutter_workshop/features/splash/splash_view.dart';

import 'core/theme/app_theme.dart';
import 'features/auth/views/login/login_view.dart';

class MyApp extends StatelessWidget {
  // static view
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Qpay',
        theme: AppTheme.light,
        home: SplashScreen() , // first screen should be opened
    );
  }
}