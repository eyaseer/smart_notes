import 'package:flutter/material.dart';

/// App color scheme for both light and dark themes
class AppColors {
  // Light Theme Colors
  static const Color lightPrimary = Color(0xFF6366F1);
  static const Color lightAccent = Color(0xFF3B82F6);
  static const Color lightBackground = Color(0xFFF8F9FA);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightText = Color(0xFF1F2937);
  static const Color lightSubtext = Color(0xFF6B7280);
  static const Color lightBorder = Color(0xFFE5E7EB);

  // Dark Theme Colors
  static const Color darkPrimary = Color(0xFF818CF8);
  static const Color darkAccent = Color(0xFF60A5FA);
  static const Color darkBackground = Color(0xFF1F2937);
  static const Color darkCard = Color(0xFF374151);
  static const Color darkText = Color(0xFFF9FAFB);
  static const Color darkSubtext = Color(0xFFD1D5DB);
  static const Color darkBorder = Color(0xFF4B5563);

  // Universal Colors
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFFBBF24);
  static const Color info = Color(0xFF0EA5E9);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [lightPrimary, lightAccent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkPrimaryGradient = LinearGradient(
    colors: [darkPrimary, darkAccent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
