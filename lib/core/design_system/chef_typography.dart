import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'chef_colors.dart';

abstract final class ChefTypography {
  static TextStyle displayLg = GoogleFonts.plusJakartaSans(
    fontSize: 40,
    height: 48 / 40,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.02 * 40,
    color: ChefColors.onSurface,
  );

  static TextStyle headlineLg = GoogleFonts.plusJakartaSans(
    fontSize: 32,
    height: 40 / 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.01 * 32,
    color: ChefColors.onSurface,
  );

  static TextStyle headlineLgMobile = GoogleFonts.plusJakartaSans(
    fontSize: 28,
    height: 34 / 28,
    fontWeight: FontWeight.w700,
    color: ChefColors.onSurface,
  );

  static TextStyle headlineMd = GoogleFonts.plusJakartaSans(
    fontSize: 24,
    height: 32 / 24,
    fontWeight: FontWeight.w700,
    color: ChefColors.onSurface,
  );

  static TextStyle bodyLg = GoogleFonts.workSans(
    fontSize: 18,
    height: 28 / 18,
    fontWeight: FontWeight.w400,
    color: ChefColors.onSurface,
  );

  static TextStyle bodyMd = GoogleFonts.workSans(
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w400,
    color: ChefColors.onSurface,
  );

  static TextStyle labelMd = GoogleFonts.plusJakartaSans(
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.01 * 14,
    color: ChefColors.onSurfaceVariant,
  );

  static TextStyle labelSm = GoogleFonts.plusJakartaSans(
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w700,
    color: ChefColors.onSurfaceVariant,
  );

  static TextStyle button = GoogleFonts.plusJakartaSans(
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w700,
    color: ChefColors.onPrimary,
  );

  static TextTheme textTheme = TextTheme(
    displayLarge: displayLg,
    headlineLarge: headlineLg,
    headlineMedium: headlineLgMobile,
    headlineSmall: headlineMd,
    bodyLarge: bodyLg,
    bodyMedium: bodyMd,
    labelMedium: labelMd,
    labelSmall: labelSm,
  );
}
