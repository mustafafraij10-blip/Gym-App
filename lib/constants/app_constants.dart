import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF0E8F88);
  static const Color accent = Color(0xFFE53935);
  static const Color background = Color(0xFFF2F6FA);
  static const Color card = Colors.white;
  static const Color textPrimary = Color(0xFF1D2433);
  static const Color textSecondary = Color(0xFF7A8494);
  static const Color border = Color(0xFFE4E9F0);
}

class AppSizes {
  static const double radius = 18;
  static const double screenPadding = 16;
}

class AppTextStyles {
  static const TextStyle title = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    color: AppColors.textPrimary,
  );

  static const TextStyle muted = TextStyle(
    fontSize: 13,
    color: AppColors.textSecondary,
  );
}
