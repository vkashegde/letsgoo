import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme(TextTheme textTheme) {
    const seed = Color(0xFF7C4DFF);
    const surface = Color(0xFF0E0F1A);
    const onSurface = Color(0xFFF7F4FF);
    const accent = Color(0xFF00E5FF);

    final colorScheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.dark,
      surface: surface,
      onSurface: onSurface,
      primary: seed,
      secondary: accent,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: surface,
      textTheme: textTheme.apply(bodyColor: onSurface, displayColor: onSurface),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest.withOpacity(0.4),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        labelStyle: textTheme.bodyMedium?.copyWith(
          color: onSurface.withOpacity(0.7),
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(
          color: onSurface.withOpacity(0.6),
        ),
        floatingLabelStyle: textTheme.bodySmall?.copyWith(
          color: colorScheme.primary,
        ),
        prefixIconColor: onSurface.withOpacity(0.7),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: surface,
        foregroundColor: onSurface,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: onSurface,
          fontWeight: FontWeight.w700,
        ),
      ),
      chipTheme: ChipThemeData(
        shape: StadiumBorder(side: BorderSide(color: colorScheme.outline.withOpacity(0.4))),
        selectedColor: colorScheme.primary.withOpacity(0.2),
        checkmarkColor: colorScheme.primary,
        labelStyle: textTheme.labelMedium?.copyWith(color: onSurface),
        secondaryLabelStyle: textTheme.labelMedium?.copyWith(color: onSurface),
        backgroundColor: colorScheme.surfaceContainerHighest.withOpacity(0.3),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: colorScheme.primary),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainerHighest.withOpacity(0.35),
        elevation: 0,
        margin: const EdgeInsets.symmetric(vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
    );
  }
}
