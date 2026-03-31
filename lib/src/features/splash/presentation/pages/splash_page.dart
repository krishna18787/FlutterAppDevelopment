import 'dart:async';

import 'package:flutter/material.dart';
import 'package:my_app/src/app/app.dart';
import 'package:my_app/src/core/design_system/tokens/app_colors.dart';
import 'package:my_app/src/core/design_system/tokens/app_radii.dart';
import 'package:my_app/src/core/design_system/tokens/app_spacing.dart';
import 'package:my_app/src/core/design_system/widgets/app_brand_mark.dart';
import 'package:my_app/src/core/design_system/widgets/app_shell_background.dart';
import 'package:my_app/src/core/services/local_storage_service.dart';
import 'package:my_app/src/core/utils/app_logger.dart';
import 'package:my_app/src/core/utils/app_navigator.dart';
import 'package:my_app/src/shared/extensions/build_context_x.dart';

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
    AppLogger.info('Splash screen opened');
    _redirectTimer = Timer(const Duration(seconds: 2), () {
      if (!mounted) {
        return;
      }
      final hasSeenOnboarding = LocalStorageService.getBool(
        StorageKeys.onboardingSeen,
      );
      final isLoggedIn = LocalStorageService.getBool(StorageKeys.isLoggedIn);
      AppLogger.debug('Redirecting to onboarding');
      if (!hasSeenOnboarding) {
        AppNavigator.pushReplacementNamed(context, '/onboarding');
        return;
      }

      AppNavigator.pushReplacementNamed(
        context,
        isLoggedIn ? '/home' : '/login',
      );
    });
  }

  @override
  void dispose() {
    _redirectTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final environment = context.environment;
    AppLogger.info('Splash screen created');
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
                const AppBrandMark(size: 88),
                const SizedBox(height: AppSpacing.lg),
                Text(l10n.appTitle, style: textTheme.displayMedium),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  l10n.splashTagline,
                  style: textTheme.titleLarge?.copyWith(
                    color: AppColors.primaryDeep,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(l10n.splashDescription, style: textTheme.bodyLarge),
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
