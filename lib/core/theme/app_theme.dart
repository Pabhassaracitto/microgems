// lib/core/theme/app_theme.dart

import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF5B4A3F);
  static const Color backgroundWarm = Color(0xFFFDFBF9);
  static const Color textMain = Color(0xFF1F2937);
  static const Color textSub = Color(0xFF6B7280);

  /// Noto Sans (subset) — hiển thị đúng chữ Pali có dấu, kể cả khi offline.
  static const String fontFamily = 'NotoSans';

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      // Font đóng gói sẵn, đủ dấu Pali (ṅ, ṃ…) + tiếng Việt — xem pubspec.yaml
      fontFamily: fontFamily,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF6750A4),
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: Colors.white,
      textTheme: const TextTheme(
        // Bit Name
        displayLarge: TextStyle(
          fontSize: 72,
          fontWeight: FontWeight.bold,
          color: Colors.black,
          letterSpacing: -1.0,
        ),
        // Translation
        headlineMedium: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w500,
          color: Color(0xFF4A4A4A),
        ),
        // Citation
        bodySmall: TextStyle(
          fontSize: 16,
          fontStyle: FontStyle.italic,
          color: Colors.grey,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Color(0xFFE0E0E0), width: 1),
        ),
      ),
    );
  }
}
