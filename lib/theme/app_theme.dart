
import 'package:flutter/material.dart';

class AppTheme {
  static const Color bleuPrincipal = Color(0xFF1B3972);
  static const Color fond = Color(0xFFF4F5F9);

  static ThemeData theme = ThemeData(
    useMaterial3: true,

    primaryColor: bleuPrincipal,

    scaffoldBackgroundColor: fond,

    colorScheme: ColorScheme.fromSeed(
      seedColor: bleuPrincipal,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: bleuPrincipal,
      foregroundColor: Colors.white,
      centerTitle: false,
      elevation: 0,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: bleuPrincipal,
        foregroundColor: Colors.white,
        minimumSize: const Size(0, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
    ),
  );
}
