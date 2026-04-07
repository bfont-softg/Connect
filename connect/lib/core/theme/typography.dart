import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

/// Connect App Typography
/// Source: appstyle.md - Identity Manual
/// Headers: Astronpoliz (geometric, modern, friendly)
/// Body: Nunito Sans (readable, neutral, professional)
class ConnectTypography {
  ConnectTypography._();

  // Base styles using Google Fonts as fallback
  // Note: Astronpoliz may need to be added as custom asset
  static TextStyle get _headerBase => GoogleFonts.inter(
        fontWeight: FontWeight.w700,
        color: ConnectColors.textPrimary,
      );

  static TextStyle get _bodyBase => GoogleFonts.nunitoSans(
        fontWeight: FontWeight.w400,
        color: ConnectColors.textPrimary,
      );

  // Display styles (large headers)
  static TextStyle get displayLarge => _headerBase.copyWith(
        fontSize: 57,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.25,
        height: 1.12,
      );

  static TextStyle get displayMedium => _headerBase.copyWith(
        fontSize: 45,
        fontWeight: FontWeight.w700,
        letterSpacing: 0,
        height: 1.16,
      );

  static TextStyle get displaySmall => _headerBase.copyWith(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        height: 1.22,
      );

  // Headline styles
  static TextStyle get headlineLarge => _headerBase.copyWith(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        letterSpacing: 0,
        height: 1.25,
      );

  static TextStyle get headlineMedium => _headerBase.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        height: 1.29,
      );

  static TextStyle get headlineSmall => _headerBase.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        height: 1.33,
      );

  // Title styles
  static TextStyle get titleLarge => _headerBase.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        height: 1.27,
      );

  static TextStyle get titleMedium => _headerBase.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.15,
        height: 1.5,
      );

  static TextStyle get titleSmall => _headerBase.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
        height: 1.43,
      );

  // Label styles
  static TextStyle get labelLarge => _bodyBase.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
        height: 1.43,
      );

  static TextStyle get labelMedium => _bodyBase.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
        height: 1.33,
      );

  static TextStyle get labelSmall => _bodyBase.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
        height: 1.45,
      );

  // Body styles
  static TextStyle get bodyLarge => _bodyBase.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.5,
        height: 1.5,
      );

  static TextStyle get bodyMedium => _bodyBase.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.25,
        height: 1.43,
      );

  static TextStyle get bodySmall => _bodyBase.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.4,
        height: 1.33,
      );

  // Special styles
  static TextStyle get brand => _headerBase.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w800,
        letterSpacing: 2,
        color: ConnectColors.connectBlue,
      );

  static TextStyle get cta => _headerBase.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        letterSpacing: 1,
      );

  static TextStyle get error => _bodyBase.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: ConnectColors.error,
      );
}