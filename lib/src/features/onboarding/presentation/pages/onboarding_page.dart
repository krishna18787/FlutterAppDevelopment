import 'package:flutter/material.dart';
import 'package:my_app/src/core/design_system/tokens/app_colors.dart';
import 'package:my_app/src/core/design_system/tokens/app_spacing.dart';
import 'package:my_app/src/core/design_system/widgets/app_primary_button.dart';
import 'package:my_app/src/core/design_system/widgets/app_shell_background.dart';
import 'package:my_app/src/core/design_system/widgets/app_surface_card.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    const points = [
      ('Daily flow', 'Plan work blocks, personal rituals, and focus windows.'),
      ('Shared cadence', 'Keep teams aligned with simple status snapshots.'),
      (
        'Better follow-through',
        'Move from goals to action with less friction.',
      ),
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
                Text(
                  'Design your day with intent.',
                  style: textTheme.displaySmall,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Aster combines a calm interface with strong information hierarchy so the first-run experience already feels like a product, not a placeholder.',
                  style: textTheme.bodyLarge,
                ),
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
                  label: 'Continue to login',
                  icon: Icons.arrow_forward_rounded,
                  onPressed: () =>
                      Navigator.of(context).pushReplacementNamed('/login'),
                ),
                const SizedBox(height: AppSpacing.sm),
                Center(
                  child: Text(
                    'Curated for clean onboarding, scalable architecture, and quick iteration.',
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
