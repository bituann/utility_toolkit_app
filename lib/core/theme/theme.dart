import 'package:flutter/material.dart';

class UtilityToolkitAppTheme {
  static final lightTheme =
      ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: Color(0xFF2563EB),
          onPrimary: Color(0xFFFFFFFF),
          secondary: Color(0xFF10B981),
          onSecondary: Color(0xFFFFFFFF),
          tertiary: Color(0xFFF59E0B),
          onTertiary: Color(0xFF000000),
          error: Color(0xFFEF4444),
          onError: Color(0xFFFFFFFF),
          surface: Color(0xFFFFFFFF),
          onSurface: Color(0xFF111827),
        ),
        scaffoldBackgroundColor: Color(0xFFF9FAFB),
      ).copyWith(
        inputDecorationTheme: InputDecorationTheme(
          filled: false,
          fillColor: Colors.transparent,
          contentPadding: EdgeInsets.all(12),
          hintStyle: TextStyle(
            fontSize: 12,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w400,
          ),
        ),
      );
}
