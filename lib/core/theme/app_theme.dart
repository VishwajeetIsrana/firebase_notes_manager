import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF1a1a1a);
  static const Color dark = Color(0xFF111827);
  static const Color gray100 = Color(0xFFF3F4F6);
  static const Color gray200 = Color(0xFFE5E7EB);
  static const Color gray400 = Color(0xFF9CA3AF);
  static const Color gray500 = Color(0xFF6B7280);
  static const Color gray700 = Color(0xFF374151);
  static const Color gray800 = Color(0xFF27272A);
  static const Color error = Color(0xFFBA1A1A);

  static const List<Color> noteCardColors = [
    Color(0xFFDBEAFE), // blue-100
    Color(0xFFFCE7F3), // pink-100
    Color(0xFFFFEDD5), // orange-100
    Color(0xFFD1FAE5), // emerald-100
    Color(0xFFFFF7ED), // orange-50
    Color(0xFFFEFCE8), // yellow-50
  ];

  static const Color searchBg = Color(0xFFF3F4F6);
}

class AppTheme {
  static final _titleFont = GoogleFonts.robotoSlab;
  static final _bodyFont = GoogleFonts.poppins;

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.white,
      fontFamily: _bodyFont().fontFamily,
      appBarTheme: AppBarTheme(
        scrolledUnderElevation: 0,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.black,
        titleTextStyle: _titleFont(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.black),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.searchBg,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.black, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: _bodyFont(fontSize: 14, color: AppColors.gray400),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.black,
          foregroundColor: AppColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
          textStyle: _bodyFont(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      textTheme: TextTheme(
        headlineLarge: _titleFont(fontSize: 36, fontWeight: FontWeight.w700, letterSpacing: -0.03, height: 1.2),
        headlineMedium: _titleFont(fontSize: 24, fontWeight: FontWeight.w600, letterSpacing: -0.02, height: 1.3),
        titleLarge: _titleFont(fontSize: 18, fontWeight: FontWeight.w600, height: 1.4),
        titleMedium: _titleFont(fontSize: 16, fontWeight: FontWeight.w600, height: 1.4),
        bodyLarge: _bodyFont(fontSize: 18, fontWeight: FontWeight.w400, height: 1.6),
        bodyMedium: _bodyFont(fontSize: 16, fontWeight: FontWeight.w400, height: 1.5),
        bodySmall: _bodyFont(fontSize: 14, fontWeight: FontWeight.w400, height: 1.5),
        labelLarge: _bodyFont(fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 0.01),
        labelMedium: _bodyFont(fontSize: 12, fontWeight: FontWeight.w500, letterSpacing: 0.01),
        labelSmall: _bodyFont(fontSize: 11, fontWeight: FontWeight.w500, letterSpacing: 0.01),
      ),
    );
  }
}
