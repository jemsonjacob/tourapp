import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryBlue = Color.fromARGB(255, 50, 118, 150);
  static const Color secondaryBlue = Colors.blueGrey;
  static const Color grey = Colors.grey;
  static const Color black = Colors.black;
  static const Color errorRed = Color(0xFFB3261E);

  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color surfaceColor = Colors.white;

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: backgroundColor,
    colorScheme: const ColorScheme.light(
      primary: primaryBlue,
      onPrimary: Colors.white,
      secondary: secondaryBlue,
      error: errorRed,
      surface: surfaceColor,
    ),
  );
}
