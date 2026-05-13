import 'package:flutter/material.dart';
import 'package:tourapp/screens/splash_page.dart';
import 'package:tourapp/themes/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tour App',
      theme: AppColors.lightTheme,
      initialRoute: '/',
      routes: {'/': (context) => SplashPage()},
    );
  }
}
