import 'package:flutter/material.dart';

class MainTheme {
  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: Color(0xFF2D2C88),

    scaffoldBackgroundColor: Colors.white,

    cardColor: Color(0xFFEEEEEE),

    splashColor: Colors.grey.withValues(alpha: 0.3),

    appBarTheme: AppBarTheme(
      backgroundColor: Color(0xFF2D2C88),
      foregroundColor: Colors.white,
    ),

    cardTheme: CardThemeData(
      margin: const EdgeInsets.all(0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 2,
      color: Color(0xFFEEEEEE),
    ),

    iconTheme: IconThemeData(
      color: Color(0xFF2D2C88),
    ),

    colorScheme: ColorScheme.light(
      brightness: Brightness.light,
      primary: Color(0xFF2D2C88),
      onPrimary: Colors.white,
      surface: Color(0xFFEEEEEE),
      onSurface: Color(0xFF2D2C88),
      onSurfaceVariant: Colors.grey[600],
    ),

    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: Colors.grey,
    ),

    inputDecorationTheme: InputDecorationTheme(
      labelStyle: TextStyle(
        fontSize: 16,
        color: Color(0xFF2D2C88),
        fontWeight: FontWeight.w600,
      ),
      hintStyle: TextStyle(
        fontSize: 16,
        color: Colors.grey,
      ),
      errorStyle: TextStyle(
        color: Colors.red,
        fontSize: 14,
      ),
      border: outlineTextFieldBorder,
      enabledBorder: outlineTextFieldBorder,
      focusedBorder: outlineTextFieldBorder,
      focusedErrorBorder: outlineTextFieldBorder,
      disabledBorder: outlineTextFieldBorder,
      errorBorder: outlineTextFieldErrorBorder,
    ),

    textTheme: TextTheme(
      bodyMedium: TextStyle(
        color: Colors.grey[600],
        fontSize: 15,
      ),
    ),
  );

  static OutlineInputBorder get outlineTextFieldBorder => OutlineInputBorder(
    borderSide: BorderSide(
      color: Color(0xFF2D2C88),
      width: 1,
    ),
    borderRadius: BorderRadius.circular(12),
  );

  static OutlineInputBorder get outlineTextFieldErrorBorder => OutlineInputBorder(
    borderSide: BorderSide(
      color: Colors.red,
      width: 1,
    ),
    borderRadius: BorderRadius.circular(12),
  );
}
