import 'package:flutter/material.dart';

abstract final class AppTheme {
  static final light = _build(
    ColorScheme.fromSeed(
      seedColor: const Color(0xFF558B2F),
      brightness: Brightness.light,
      surface: const Color(0xFFF3F8EE),
      onSurface: const Color(0xFF182017),
      surfaceContainerLow: Colors.white,
      primary: const Color(0xFF365D22),
      onPrimary: Colors.white,
    ),
    appBarColor: const Color(0xFF365D22),
    appBarText: Colors.white,
  );

  static final dark = _build(
    ColorScheme.fromSeed(
      seedColor: const Color(0xFF90C873),
      brightness: Brightness.dark,
      surface: const Color(0xFF131A12),
      onSurface: const Color(0xFFE6F0E2),
      surfaceContainerLow: const Color(0xFF212C1F),
      primary: const Color(0xFFA9DB8C),
      onPrimary: const Color(0xFF192E0D),
    ),
    appBarColor: const Color(0xFF263D24),
    appBarText: const Color(0xFFDEF5CD),
  );

  static ThemeData _build(
    ColorScheme colors, {
    required Color appBarColor,
    required Color appBarText,
  }) {
    final theme = ThemeData(colorScheme: colors);
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(28),
    );

    return theme.copyWith(
      scaffoldBackgroundColor: colors.surface,
      appBarTheme: AppBarThemeData(
        backgroundColor: appBarColor,
        foregroundColor: appBarText,
        surfaceTintColor: Colors.transparent,
      ),
      textTheme: theme.textTheme.apply(
        bodyColor: colors.onSurface,
        displayColor: colors.onSurface,
      ),
      cardTheme: CardThemeData(
        color: colors.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
      ),
      iconTheme: IconThemeData(color: colors.primary),
      listTileTheme: ListTileThemeData(iconColor: colors.primary),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          textStyle: theme.textTheme.labelLarge?.copyWith(fontSize: 18),
          shape: buttonShape,
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: colors.surfaceContainerLow,
        prefixIconColor: colors.primary,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(28)),
      ),
    );
  }
}
