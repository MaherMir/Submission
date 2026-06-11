import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const String _font = 'poppins';

  static const TextStyle onboardingTitle = TextStyle(
    fontFamily: _font,
    fontSize: 36,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.35,
    letterSpacing: 0,
  );

  static const TextStyle buttonLabel = TextStyle(
    fontFamily: _font,
    fontSize: 24,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    letterSpacing: 0,
  );
}
