// TODO: Implementasi AppTheme
//
// File ini akan berisi ThemeData lengkap untuk aplikasi Ojek Online.
//
// Yang perlu diimplementasikan:
// - darkTheme: ThemeData menggunakan AppColors.background + AppColors.primary
// - ColorScheme.dark dengan brand color hijau
// - TextTheme menggunakan Google Fonts atau system font
// - AppBarTheme, ElevatedButtonTheme, InputDecorationTheme, CardTheme
//
// Contoh struktur:
// class AppTheme {
//   AppTheme._();
//   static ThemeData get darkTheme => ThemeData(
//     useMaterial3: true,
//     brightness: Brightness.dark,
//     colorScheme: ColorScheme.dark(primary: AppColors.primary),
//     ...
//   );
// }

import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          surface: AppColors.surface,
          error: AppColors.error,
        ),
        scaffoldBackgroundColor: AppColors.background,
        // TODO: tambahkan TextTheme, AppBarTheme, ButtonTheme, dll
      );
}
