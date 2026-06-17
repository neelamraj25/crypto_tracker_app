import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF5F0EB),
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF1A1A1A),
          surface: Color(0xFFF5F0EB),
        ),
        cardColor: const Color(0xFFECE7E0),
        dividerColor: Colors.black12,
        textTheme: const TextTheme(
          displayLarge: TextStyle(color: Color(0xFF1A1A1A), fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(color: Color(0xFF1A1A1A)),
          bodyMedium: TextStyle(color: Color(0xFF555555)),
          labelSmall: TextStyle(color: Color(0xFF888888), letterSpacing: 1.2),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFECE7E0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          hintStyle: const TextStyle(color: Color(0xFF999999)),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF5F0EB),
          foregroundColor: Color(0xFF1A1A1A),
          elevation: 0,
        ),
      );

  static ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0D0D0D),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFFFFFF),
          surface: Color(0xFF0D0D0D),
        ),
        cardColor: const Color(0xFF1C1C1C),
        dividerColor: Colors.white12,
        textTheme: const TextTheme(
          displayLarge: TextStyle(color: Color(0xFFFFFFFF), fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(color: Color(0xFFFFFFFF)),
          bodyMedium: TextStyle(color: Color(0xFFAAAAAA)),
          labelSmall: TextStyle(color: Color(0xFF666666), letterSpacing: 1.2),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF1C1C1C),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          hintStyle: const TextStyle(color: Color(0xFF555555)),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0D0D0D),
          foregroundColor: Color(0xFFFFFFFF),
          elevation: 0,
        ),
      );
}
