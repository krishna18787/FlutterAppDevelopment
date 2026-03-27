import 'package:flutter/material.dart';

final class AppShadows {
  const AppShadows._();

  static List<BoxShadow> soft = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.06),
      blurRadius: 24,
      offset: const Offset(0, 10),
    ),
  ];

  static List<BoxShadow> glow = [
    BoxShadow(
      color: const Color(0xFF0E7C86).withValues(alpha: 0.18),
      blurRadius: 32,
      offset: const Offset(0, 14),
    ),
  ];
}
