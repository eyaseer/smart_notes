import 'package:flutter/material.dart';
import 'colors.dart';

/// App typography and styling constants
class AppStyles {
  // Text Styles - Light Theme
  static const TextStyle lightHeadingLarge = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w800,
    color: AppColors.lightText,
    letterSpacing: -0.5,
  );

  static const TextStyle lightHeadingMedium = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.lightText,
  );

  static const TextStyle lightHeadingSmall = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.lightText,
  );

  static const TextStyle lightBodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.lightText,
  );

  static const TextStyle lightBodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.lightText,
  );

  static const TextStyle lightBodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.lightSubtext,
  );

  static const TextStyle lightCaption = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.lightSubtext,
  );

  // Text Styles - Dark Theme
  static const TextStyle darkHeadingLarge = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w800,
    color: AppColors.darkText,
    letterSpacing: -0.5,
  );

  static const TextStyle darkHeadingMedium = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.darkText,
  );

  static const TextStyle darkHeadingSmall = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.darkText,
  );

  static const TextStyle darkBodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.darkText,
  );

  static const TextStyle darkBodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.darkText,
  );

  static const TextStyle darkBodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.darkSubtext,
  );

  static const TextStyle darkCaption = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.darkSubtext,
  );

  // Border Radius Constants
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXL = 20.0;

  // Padding Constants
  static const double paddingXS = 4.0;
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXL = 32.0;

  // Box Shadows
  static const BoxShadow lightShadow = BoxShadow(
    color: Color(0x19000000),
    blurRadius: 8,
    offset: Offset(0, 4),
  );

  static const BoxShadow darkShadow = BoxShadow(
    color: Color(0x33000000),
    blurRadius: 8,
    offset: Offset(0, 4),
  );

  static const List<BoxShadow> cardShadow = [lightShadow];
  static const List<BoxShadow> darkCardShadow = [darkShadow];
}
