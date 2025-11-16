import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryPurple = Color(0xFF9B6ED8);
  static const Color primaryPurpleDark = Color(0xFF7B4FC8);
  static const Color backgroundStart = Color(0xFFE8D9FF);
  static const Color backgroundEnd = Color(0xFFD6E9FF);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF4A2C5A);
  static const Color textSecondary = Color(0xFF7A5A8A);
  static const Color textLight = Color(0xFF9B9B9B);
}

class AppStyles {
  static const double borderRadius = 20.0;
  static const double borderRadiusLarge = 25.0;
  static const double padding = 16.0;
  static const double paddingLarge = 20.0;
  static const double spacing = 16.0;
  static const double spacingLarge = 20.0;
}

class AppTextStyles {
  static const TextStyle titleLarge = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle titleMedium = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );
}

