import 'package:flutter/material.dart';
import 'package:el3emara/core/theme/app_colors.dart';
import 'package:el3emara/core/constants/app_assets.dart';

abstract final class AppTheme {
  static final light = ThemeData(
    fontFamily: AppAssets.font,

    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.blue,
    ),

    scaffoldBackgroundColor: AppColors.background,
  );
}