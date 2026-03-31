import 'package:flutter/material.dart';
import 'package:my_app/src/core/design_system/tokens/app_colors.dart';
import 'package:my_app/src/core/design_system/tokens/app_spacing.dart';
import 'package:my_app/src/core/design_system/widgets/app_primary_button.dart';
import 'package:my_app/src/core/design_system/widgets/app_shell_background.dart';
import 'package:my_app/src/core/design_system/widgets/app_surface_card.dart';
import 'package:my_app/src/core/services/local_storage_service.dart';
import 'package:my_app/src/core/utils/app_logger.dart';
import 'package:my_app/src/core/utils/app_navigator.dart';
import 'package:my_app/src/core/utils/app_toast.dart';
import 'package:my_app/src/shared/extensions/build_context_x.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = context.textTheme;
    final points = [
      (l10n.onboardingItem1Title, l10n.onboardingItem1Description),
      (l10n.onboardingItem2Title, l10n.onboardingItem2Description),
      (l10n.onboardingItem3Title, l10n.onboardingItem3Description),
    ];

    return Scaffold(
      body: AppShellBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: AppSpacing.md),
                Text(l10n.onboardingTitle, style: textTheme.displaySmall),
                const SizedBox(height: AppSpacing.md),
                Text(l10n.onboardingDescription, style: textTheme.bodyLarge),
                const SizedBox(height: AppSpacing.xl),
                Expanded(
                  child: ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    itemCount: points.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.md),
                    itemBuilder: (context, index) {
                      final item = points[index];
                      return AppSurfaceCard(
                        child: Row(
                          children: [
                            Container(
                              width: 52,
                              height: 52,
                              decoration: BoxDecoration(
                                gradient: index.isEven
                                    ? AppColors.brandGradient
                                    : AppColors.accentGradient,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '0${index + 1}',
                                style: textTheme.titleMedium?.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.$1, style: textTheme.titleLarge),
                                  const SizedBox(height: AppSpacing.xs),
                                  Text(item.$2, style: textTheme.bodyMedium),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                AppPrimaryButton(
                  label: l10n.continueToLogin,
                  icon: Icons.arrow_forward_rounded,
                  onPressed: () async {
                    await LocalStorageService.setBool(
                      StorageKeys.onboardingSeen,
                      true,
                    );
                    if (!context.mounted) {
                      return;
                    }
                    AppLogger.info('Onboarding finished');
                    context.showToast(
                      l10n.onboardingCompleted,
                      type: AppToastType.success,
                    );
                    AppNavigator.pushReplacementNamed(context, '/login');
                  },
                ),
                const SizedBox(height: AppSpacing.sm),
                Center(
                  child: Text(
                    l10n.onboardingFooter,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.slate,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
