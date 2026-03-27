import 'dart:async';

import 'package:flutter/material.dart';
import 'package:my_app/src/app/app.dart';
import 'package:my_app/src/core/design_system/tokens/app_colors.dart';
import 'package:my_app/src/core/design_system/tokens/app_radii.dart';
import 'package:my_app/src/core/design_system/tokens/app_spacing.dart';
import 'package:my_app/src/core/design_system/widgets/app_shell_background.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? _redirectTimer;

  @override
  void initState() {
    super.initState();
    _redirectTimer = Timer(const Duration(seconds: 2), () {
      if (!mounted) {
        return;
      }
      Navigator.of(context).pushReplacementNamed('/onboarding');
    });
  }

  @override
  void dispose() {
    _redirectTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final environment = context.environment;

    return Scaffold(
      body: AppShellBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.82),
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                    ),
                    child: Text(environment.name),
                  ),
                ),
                const Spacer(),
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    gradient: AppColors.brandGradient,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'A',
                    style: textTheme.displayMedium?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text('Aster', style: textTheme.displayMedium),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Plan smart. Move faster.',
                  style: textTheme.titleLarge?.copyWith(
                    color: AppColors.primaryDeep,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'A refined starter experience for onboarding, authentication, and a polished home shell.',
                  style: textTheme.bodyLarge,
                ),
                const Spacer(),
                const LinearProgressIndicator(
                  minHeight: 6,
                  borderRadius: BorderRadius.all(
                    Radius.circular(AppRadii.pill),
                  ),
                  color: AppColors.primary,
                  backgroundColor: AppColors.mist,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
