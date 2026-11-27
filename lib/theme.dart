import 'package:flutter/material.dart';

/// Warna utama aplikasi. Ubah di sini untuk mengganti tema seluruh aplikasi.
class AppColors {
  static const bg = Color(0xFFF3F6F1);
  static const border = Color(0xFFE1E8DF);
  static const primary = Color(0xFF1F5C43);
  static const primaryTint = Color(0xFFE4F0E8);
  static const text = Color(0xFF17261E);
  static const muted = Color(0xFF566A5F);
  static const amber = Color(0xFF9A4D00);
  static const amberTint = Color(0xFFFDF0DC);
  static const red = Color(0xFFB3261E);
  static const redTint = Color(0xFFFDE8E6);
  static const blue = Color(0xFF1D5FA8);
  static const blueTint = Color(0xFFE6EFFA);
  static const neutralTint = Color(0xFFEEF2ED);
}

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    primary: AppColors.primary,
    surface: Colors.white,
  );
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.bg,
  );

  return base.copyWith(
    textTheme: base.textTheme.apply(
      bodyColor: AppColors.text,
      displayColor: AppColors.text,
    ),
    dividerColor: AppColors.border,
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      height: 72,
      indicatorColor: AppColors.primaryTint,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final selected = states.contains(WidgetState.selected);
        return TextStyle(
          fontSize: 11,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
          color: selected ? AppColors.primary : AppColors.muted,
        );
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        final selected = states.contains(WidgetState.selected);
        return IconThemeData(
          size: 22,
          color: selected ? AppColors.primary : AppColors.muted,
        );
      }),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.all(Colors.white),
      trackColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.selected)
            ? AppColors.primary
            : const Color(0xFFB9C6BD);
      }),
      trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
    ),
  );
}
