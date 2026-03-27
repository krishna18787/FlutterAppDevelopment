import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_app/src/core/design_system/tokens/app_colors.dart';

final class AppTypography {
  const AppTypography._();

  static TextTheme textTheme() {
    final base = ThemeData.light().textTheme;
    final display = GoogleFonts.spaceGroteskTextTheme(base);
    final body = GoogleFonts.plusJakartaSansTextTheme(base);

    return body.copyWith(
      displayLarge: display.displayLarge?.copyWith(
        color: AppColors.ink,
        fontWeight: FontWeight.w700,
        letterSpacing: -1.5,
      ),
      displayMedium: display.displayMedium?.copyWith(
        color: AppColors.ink,
        fontWeight: FontWeight.w700,
        letterSpacing: -1.1,
      ),
      displaySmall: display.displaySmall?.copyWith(
        color: AppColors.ink,
        fontWeight: FontWeight.w700,
      ),
      headlineLarge: display.headlineLarge?.copyWith(
        color: AppColors.ink,
        fontWeight: FontWeight.w700,
      ),
      headlineMedium: display.headlineMedium?.copyWith(
        color: AppColors.ink,
        fontWeight: FontWeight.w700,
      ),
      headlineSmall: display.headlineSmall?.copyWith(
        color: AppColors.ink,
        fontWeight: FontWeight.w700,
      ),
      titleLarge: body.titleLarge?.copyWith(
        color: AppColors.ink,
        fontWeight: FontWeight.w700,
      ),
      titleMedium: body.titleMedium?.copyWith(
        color: AppColors.ink,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: body.bodyLarge?.copyWith(
        color: AppColors.slate,
        height: 1.45,
        fontWeight: FontWeight.w500,
      ),
      bodyMedium: body.bodyMedium?.copyWith(
        color: AppColors.slate,
        height: 1.5,
      ),
      labelLarge: body.labelLarge?.copyWith(
        color: AppColors.ink,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
