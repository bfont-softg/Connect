import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

/// Connect App Theme
/// Combines brand colors, typography, and Material theming
class ConnectTheme {
  ConnectTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: _colorScheme,
      scaffoldBackgroundColor: ConnectColors.softIvory,
      appBarTheme: _appBarTheme,
      textTheme: _textTheme,
      elevatedButtonTheme: _elevatedButtonTheme,
      outlinedButtonTheme: _outlinedButtonTheme,
      textButtonTheme: _textButtonTheme,
      inputDecorationTheme: _inputDecorationTheme,
      cardTheme: _cardTheme,
      bottomNavigationBarTheme: _bottomNavBarTheme,
      dividerTheme: _dividerTheme,
      snackBarTheme: _snackBarTheme,
    );
  }

  static ColorScheme get _colorScheme => const ColorScheme(
        brightness: Brightness.light,
        primary: ConnectColors.connectBlue,
        onPrimary: ConnectColors.textOnPrimary,
        primaryContainer: ConnectColors.connectBlue,
        onPrimaryContainer: ConnectColors.white,
        secondary: ConnectColors.humanCoral,
        onSecondary: ConnectColors.textOnPrimary,
        secondaryContainer: ConnectColors.humanCoral,
        onSecondaryContainer: ConnectColors.white,
        tertiary: ConnectColors.brightCyan,
        onTertiary: ConnectColors.deepSpace,
        error: ConnectColors.error,
        onError: ConnectColors.white,
        surface: ConnectColors.surface,
        onSurface: ConnectColors.textPrimary,
        surfaceContainerHighest: ConnectColors.surfaceVariant,
        outline: ConnectColors.divider,
      );

  static AppBarTheme get _appBarTheme => AppBarTheme(
        backgroundColor: ConnectColors.softIvory,
        foregroundColor: ConnectColors.textPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: ConnectColors.textPrimary,
        ),
      );

  static TextTheme get _textTheme => TextTheme(
        displayLarge: GoogleFonts.inter(
          fontSize: 57,
          fontWeight: FontWeight.w800,
          color: ConnectColors.textPrimary,
        ),
        displayMedium: GoogleFonts.inter(
          fontSize: 45,
          fontWeight: FontWeight.w700,
          color: ConnectColors.textPrimary,
        ),
        displaySmall: GoogleFonts.inter(
          fontSize: 36,
          fontWeight: FontWeight.w600,
          color: ConnectColors.textPrimary,
        ),
        headlineLarge: GoogleFonts.inter(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: ConnectColors.textPrimary,
        ),
        headlineMedium: GoogleFonts.inter(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          color: ConnectColors.textPrimary,
        ),
        headlineSmall: GoogleFonts.inter(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: ConnectColors.textPrimary,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: ConnectColors.textPrimary,
        ),
        titleMedium: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: ConnectColors.textPrimary,
        ),
        titleSmall: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: ConnectColors.textPrimary,
        ),
        bodyLarge: GoogleFonts.nunitoSans(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: ConnectColors.textPrimary,
        ),
        bodyMedium: GoogleFonts.nunitoSans(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: ConnectColors.textPrimary,
        ),
        bodySmall: GoogleFonts.nunitoSans(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: ConnectColors.textSecondary,
        ),
        labelLarge: GoogleFonts.nunitoSans(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: ConnectColors.textPrimary,
        ),
        labelMedium: GoogleFonts.nunitoSans(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: ConnectColors.textSecondary,
        ),
        labelSmall: GoogleFonts.nunitoSans(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: ConnectColors.textHint,
        ),
      );

  static ElevatedButtonThemeData get _elevatedButtonTheme =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ConnectColors.connectBlue,
          foregroundColor: ConnectColors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      );

  static OutlinedButtonThemeData get _outlinedButtonTheme =>
      OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ConnectColors.connectBlue,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          side: const BorderSide(color: ConnectColors.connectBlue, width: 2),
          textStyle: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      );

  static TextButtonThemeData get _textButtonTheme => TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: ConnectColors.connectBlue,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          textStyle: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      );

  static InputDecorationTheme get _inputDecorationTheme => InputDecorationTheme(
        filled: true,
        fillColor: ConnectColors.surface,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: ConnectColors.divider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: ConnectColors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              const BorderSide(color: ConnectColors.connectBlue, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: ConnectColors.error),
        ),
        labelStyle: GoogleFonts.nunitoSans(
          color: ConnectColors.textSecondary,
        ),
        hintStyle: GoogleFonts.nunitoSans(
          color: ConnectColors.textHint,
        ),
      );

  static CardThemeData get _cardTheme => CardThemeData(
        color: ConnectColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: ConnectColors.divider),
        ),
        margin: const EdgeInsets.symmetric(vertical: 8),
      );

  static BottomNavigationBarThemeData get _bottomNavBarTheme =>
      const BottomNavigationBarThemeData(
        backgroundColor: ConnectColors.surface,
        selectedItemColor: ConnectColors.connectBlue,
        unselectedItemColor: ConnectColors.textHint,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      );

  static DividerThemeData get _dividerTheme => const DividerThemeData(
        color: ConnectColors.divider,
        thickness: 1,
        space: 1,
      );

  static SnackBarThemeData get _snackBarTheme => SnackBarThemeData(
        backgroundColor: ConnectColors.deepSpace,
        contentTextStyle: GoogleFonts.nunitoSans(
          color: ConnectColors.white,
          fontSize: 14,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        behavior: SnackBarBehavior.floating,
      );
}