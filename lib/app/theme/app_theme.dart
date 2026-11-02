import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: AppTextStyles.fontFamily,
      scaffoldBackgroundColor: AppColors.stitchBackground,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.stitchPrimaryContainer,
        primary: AppColors.stitchPrimary,
        surface: AppColors.stitchSurface,
        onSurface: AppColors.stitchOnSurface,
      ),
    );
  }
}

