import 'package:flutter/material.dart';

import 'chef_colors.dart';
import 'chef_radii.dart';
import 'chef_typography.dart';

abstract final class ChefTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: ChefColors.primary,
        onPrimary: ChefColors.onPrimary,
        primaryContainer: ChefColors.primaryContainer,
        onPrimaryContainer: ChefColors.onPrimaryContainer,
        secondary: ChefColors.secondary,
        onSecondary: ChefColors.onSecondary,
        secondaryContainer: ChefColors.secondaryContainer,
        onSecondaryContainer: ChefColors.onSecondaryContainer,
        tertiary: ChefColors.tertiary,
        onTertiary: ChefColors.onTertiary,
        tertiaryContainer: ChefColors.tertiaryContainer,
        onTertiaryContainer: ChefColors.onTertiaryContainer,
        surface: ChefColors.surface,
        onSurface: ChefColors.onSurface,
        onSurfaceVariant: ChefColors.onSurfaceVariant,
        outline: ChefColors.outline,
        outlineVariant: ChefColors.outlineVariant,
        error: ChefColors.error,
        onError: ChefColors.onError,
        errorContainer: ChefColors.errorContainer,
        onErrorContainer: ChefColors.onErrorContainer,
      ),
      scaffoldBackgroundColor: ChefColors.background,
      textTheme: ChefTypography.textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: ChefColors.surface,
        foregroundColor: ChefColors.primary,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: ChefTypography.headlineMd.copyWith(color: ChefColors.primary),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ChefColors.surfaceContainerLow,
        hintStyle: ChefTypography.bodyMd.copyWith(color: ChefColors.outline),
        border: OutlineInputBorder(
          borderRadius: ChefRadii.mdBorder,
          borderSide: const BorderSide(color: ChefColors.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: ChefRadii.mdBorder,
          borderSide: const BorderSide(color: ChefColors.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: ChefRadii.mdBorder,
          borderSide: const BorderSide(color: ChefColors.primaryContainer, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: ChefColors.primaryContainer,
          foregroundColor: ChefColors.onPrimaryContainer,
          minimumSize: const Size.fromHeight(56),
          shape: RoundedRectangleBorder(borderRadius: ChefRadii.pill),
          textStyle: ChefTypography.button.copyWith(color: ChefColors.onPrimaryContainer),
        ),
      ),
      cardTheme: CardThemeData(
        color: ChefColors.surfaceContainerLowest,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: ChefRadii.lgBorder,
          side: const BorderSide(color: ChefColors.outlineVariant),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: ChefColors.inverseSurface,
        contentTextStyle: ChefTypography.bodyMd.copyWith(color: ChefColors.inverseOnSurface),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: ChefRadii.mdBorder),
      ),
    );
  }
}
