import 'package:flutter/material.dart';
import 'package:take_exam/core/colors/app_colors.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
    colorScheme: ColorScheme.light(primary: AppColors.orange),
    scaffoldBackgroundColor: AppColors.lightblue,
    appBarTheme: AppBarThemeData(
      backgroundColor: AppColors.white

    )
  );
}
