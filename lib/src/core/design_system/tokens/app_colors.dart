import 'package:flutter/material.dart';

final class AppColors {
  const AppColors._();

  static const Color ink = Color(0xFF0E1726);
  static const Color slate = Color(0xFF556070);
  static const Color mist = Color(0xFFEEF3F8);
  static const Color snow = Color(0xFFF7FAFC);
  static const Color surface = Colors.white;
  static const Color line = Color(0xFFD6DEE8);
  static const Color primary = Color(0xFF0E7C86);
  static const Color primaryDeep = Color(0xFF085C63);
  static const Color secondary = Color(0xFFFFB703);
  static const Color coral = Color(0xFFFF6B57);
  static const Color success = Color(0xFF2D9D78);
  static const Color info = Color(0xFF3A7BFF);

  static const LinearGradient brandGradient = LinearGradient(
    colors: [Color(0xFF0B485A), Color(0xFF0E7C86), Color(0xFF3AA8A4)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFFFFD166), Color(0xFFFF8A5B)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
