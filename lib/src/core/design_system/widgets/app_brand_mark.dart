import 'package:flutter/material.dart';
import 'package:my_app/src/core/design_system/tokens/app_colors.dart';
import 'package:my_app/src/core/design_system/tokens/app_radii.dart';

class AppBrandMark extends StatelessWidget {
  const AppBrandMark({this.size = 88, super.key});

  static const assetPath = 'assets/icons/app_icon.png';

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: AppColors.brandGradient,
        borderRadius: BorderRadius.circular(size * 0.32),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDeep.withValues(alpha: 0.18),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      padding: EdgeInsets.all(size * 0.14),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadii.lg),
        child: Image.asset(assetPath, fit: BoxFit.cover),
      ),
    );
  }
}
