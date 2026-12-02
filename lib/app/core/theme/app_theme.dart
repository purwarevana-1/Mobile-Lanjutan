import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static OutlineInputBorder _border(Color c, [double w = 0]) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: w == 0 ? BorderSide.none : BorderSide(color: c, width: w),
      );

  static final _radius = RoundedRectangleBorder(borderRadius: BorderRadius.circular(14));

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.light(
          primary: AppColors.accent,
          onPrimary: Colors.white,
          surface: AppColors.background,
          onSurface: AppColors.text,
          error: AppColors.danger,
        ),
        dividerColor: AppColors.border,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          foregroundColor: AppColors.text,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.tile,
          labelStyle: const TextStyle(color: AppColors.muted),
          floatingLabelStyle: const TextStyle(color: AppColors.accent),
          contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
          border: _border(AppColors.tile),
          enabledBorder: _border(AppColors.tile),
          focusedBorder: _border(AppColors.accent, 2),
          errorBorder: _border(AppColors.danger, 1),
          focusedErrorBorder: _border(AppColors.danger, 2),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.accent,
            foregroundColor: Colors.white,
            disabledBackgroundColor: AppColors.accent.withValues(alpha: .45),
            disabledForegroundColor: Colors.white,
            minimumSize: const Size.fromHeight(54),
            shape: _radius,
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            backgroundColor: AppColors.tile,
            foregroundColor: AppColors.accent,
            side: BorderSide.none,
            minimumSize: const Size.fromHeight(54),
            shape: _radius,
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: AppColors.accent),
        ),
        dialogTheme: DialogThemeData(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: AppColors.text,
          behavior: SnackBarBehavior.floating,
          shape: _radius,
        ),
      );
}
