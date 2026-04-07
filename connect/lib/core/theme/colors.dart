import 'package:flutter/material.dart';

/// Connect App Brand Colors
/// Source: appstyle.md - Identity Manual
class ConnectColors {
  ConnectColors._();

  // Primary Colors
  static const Color connectBlue = Color(0xFF1607FA);
  static const Color humanCoral = Color(0xFFFA6255);

  // Background Colors
  static const Color softIvory = Color(0xFFF3F1E4);
  static const Color deepSpace = Color(0xFF101030);

  // Accent Colors
  static const Color brightCyan = Color(0xFF44DCE7);

  // Additional Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color error = Color(0xFFE53935);
  static const Color success = Color(0xFF43A047);
  static const Color warning = Color(0xFFFFA726);

  // Text Colors
  static const Color textPrimary = deepSpace;
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textHint = Color(0xFF9CA3AF);
  static const Color textOnPrimary = white;
  static const Color textOnDark = white;

  // Surface Colors
  static const Color surface = white;
  static const Color surfaceVariant = Color(0xFFF5F5F5);
  static const Color divider = Color(0xFFE5E7EB);

  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [connectBlue, brightCyan],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient coralGradient = LinearGradient(
    colors: [humanCoral, Color(0xFFFF8A80)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}