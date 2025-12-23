import 'package:flutter/material.dart';
import 'package:one_cask/gen/fonts.gen.dart';

import 'app_colors.dart';

/// Text styles used across the app to keep typography in sync.
class AppTextStyles {
  const AppTextStyles._();

  static const _fontFamily = FontFamily.eBGaramond;

  static TextStyle get heading => const TextStyle(
        fontFamily: _fontFamily,
        color: AppColors.textPrimary,
        fontSize: 28,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
      );

  static TextStyle get title => const TextStyle(
        fontFamily: _fontFamily,
        color: AppColors.textPrimary,
        fontSize: 22,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.15,
      );

  static TextStyle get subtitle => const TextStyle(
        fontFamily: _fontFamily,
        color: AppColors.textSecondary,
        fontSize: 16,
        fontWeight: FontWeight.w500,
        height: 1.3,
      );

  static TextStyle get body => const TextStyle(
        fontFamily: _fontFamily,
        color: AppColors.textPrimary,
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 1.4,
      );

  static TextStyle get button => const TextStyle(
        fontFamily: _fontFamily,
        color: Colors.black,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.4,
      );

  static TextStyle get small => const TextStyle(
        fontFamily: _fontFamily,
        color: AppColors.textSecondary,
        fontSize: 13,
        fontWeight: FontWeight.w400,
      );
}
