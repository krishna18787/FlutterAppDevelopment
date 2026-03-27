import 'package:flutter/material.dart';
import 'package:my_app/src/core/design_system/tokens/app_colors.dart';
import 'package:my_app/src/core/design_system/tokens/app_spacing.dart';
import 'package:my_app/src/core/design_system/widgets/app_shell_background.dart';
import 'package:my_app/src/core/design_system/widgets/app_surface_card.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppShellBackground(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            AppSurfaceCard(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: AppColors.primary,
                    child: Text('KV', style: TextStyle(color: Colors.white)),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text('Krishna Kumar vvvvverma', style: textTheme.headlineSmall),
                  const SizedBox(height: AppSpacing.xs),
                  Text('Senior Product Builder', style: textTheme.bodyLarge),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: AppSpacing.sm,
                    children: const [
                      Chip(label: Text('UI Systems')),
                      Chip(label: Text('Flutter')),
                      Chip(label: Text('Strategy')),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            const _ProfileInfoTile(title: 'Email', value: 'krishna@aster.app'),
            const SizedBox(height: AppSpacing.md),
            const _ProfileInfoTile(title: 'Team', value: 'Product Experience'),
            const SizedBox(height: AppSpacing.md),
            const _ProfileInfoTile(
              title: 'Location',
              value: 'Bengaluru, India',
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileInfoTile extends StatelessWidget {
  const _ProfileInfoTile({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: textTheme.bodyMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(value, style: textTheme.titleLarge),
        ],
      ),
    );
  }
}
