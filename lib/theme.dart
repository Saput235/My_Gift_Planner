import 'package:flutter/material.dart';

class AppTheme {
  static Color pink = const Color(0xFFFFC8D8);
  static Color white = Colors.white;
  static Color textDark = Colors.black87;

  static ThemeData theme = ThemeData(
    scaffoldBackgroundColor: pink,
    fontFamily: "Poppins",
    colorScheme: const ColorScheme.light(
      primary: Color(0xFFFF8FA3),
    ),
  );
}
