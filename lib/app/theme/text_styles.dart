import 'package:flutter/material.dart';
import 'colors.dart';

class AppTextStyles {
  static TextTheme textTheme = const TextTheme(
    headlineMedium: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.w600,
      color: AppColors.textDark,
    ),
    titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
    bodyMedium: TextStyle(fontSize: 15, color: AppColors.textLight),
  );
}
