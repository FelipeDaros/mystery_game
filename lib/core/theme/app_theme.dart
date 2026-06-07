import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const primary = Color(0xFF003C33);
  static const primaryLight = Color(0xFF005C4E);
  static const primaryDark = Color(0xFF002620);
  static const secondary = Color(0xFFC8A96E);
  static const background = Color(0xFF0D1F1C);
  static const surface = Color(0xFF122B26);
  static const surfaceVariant = Color(0xFF1A3830);
  static const outline = Color(0xFF2E524A);
  static const onPrimary = Color(0xFFFFFFFF);
  static const onBackground = Color(0xFFE8F0EE);
  static const onSurface = Color(0xFFD4E4E0);
  static const success = Color(0xFF4CAF82);
  static const error = Color(0xFFCF6679);
  static const warning = Color(0xFFE8A838);
}

class AppTextStyles {
  AppTextStyles._();

  static const _base = TextStyle(fontFamily: 'Roboto', color: AppColors.onBackground);

  static final title = _base.copyWith(fontSize: 28, fontWeight: FontWeight.w700);
  static final subtitle = _base.copyWith(fontSize: 20, fontWeight: FontWeight.w500);
  static final body = _base.copyWith(fontSize: 16, fontWeight: FontWeight.w400);
  static final caption = _base.copyWith(fontSize: 12, fontWeight: FontWeight.w400);
  static final button = _base.copyWith(fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 0.5);
}

class AppTheme {
  AppTheme._();

  static ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          surface: AppColors.surface,
          error: AppColors.error,
          onPrimary: AppColors.onPrimary,
          onSurface: AppColors.onSurface,
        ),
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.surface,
          foregroundColor: AppColors.onBackground,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: AppColors.surface,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 4,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.secondary,
            foregroundColor: AppColors.primaryDark,
            textStyle: AppTextStyles.button,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          ),
        ),
        dividerColor: AppColors.outline,
        useMaterial3: true,
      );
}
