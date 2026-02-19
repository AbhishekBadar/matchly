import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const primary = Color(0xFF514EB6);
  static const secondary = Color(0xFFF6F8FE);
  static const success = Color(0xFF00C566);
  static const error = Color(0xFFE53935);
  static const pink = Color(0xFFFF4D7D);
  static const white = Colors.white;
  static const black = Color(0xFF1A1A2E);
  static const grey = Color(0xFF9E9EAE);
  static const lightGrey = Color(0xFFEEEEF3);
  static const cardShadow = Color(0x14000000);
}

class AppTheme {
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.white,
        error: AppColors.error,
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme(),
      scaffoldBackgroundColor: AppColors.white,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.black,
        ),
        iconTheme: const IconThemeData(color: AppColors.black),
      ),
    );
  }
}
