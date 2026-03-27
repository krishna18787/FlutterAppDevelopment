import 'package:flutter/material.dart';
import 'package:my_app/src/core/design_system/tokens/app_colors.dart';

class AppShellBackground extends StatelessWidget {
  const AppShellBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.snow,
        gradient: LinearGradient(
          colors: [Color(0xFFF8FCFF), Color(0xFF296988), Color(0xFFA5681B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -80,
            right: -20,
            child: _Orb(
              color: AppColors.secondary.withValues(alpha: 0.22),
              size: 220,
            ),
          ),
          Positioned(
            top: 160,
            left: -90,
            child: _Orb(
              color: AppColors.primary.withValues(alpha: 0.16),
              size: 240,
            ),
          ),
          Positioned.fill(child: child),
        ],
      ),
    );
  }
}

class _Orb extends StatelessWidget {
  const _Orb({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color, Colors.transparent]),
      ),
    );
  }
}
