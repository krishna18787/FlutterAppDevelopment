import 'package:flutter/material.dart';
import 'package:my_app/src/app/app.dart';
import 'package:my_app/src/core/design_system/tokens/app_spacing.dart';
import 'package:my_app/src/core/design_system/widgets/app_shell_background.dart';
import 'package:my_app/src/core/design_system/widgets/app_surface_card.dart';

class SettingsTab extends StatelessWidget {
  const SettingsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final environment = context.environment;

    return AppShellBackground(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            Text('Settings', style: textTheme.displaySmall),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'The environment strategy is already wired so QA, DEV, and PROD can diverge safely when services are added.',
              style: textTheme.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppSurfaceCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Current environment', style: textTheme.bodyMedium),
                  const SizedBox(height: AppSpacing.xs),
                  Text(environment.name, style: textTheme.headlineMedium),
                  const SizedBox(height: AppSpacing.md),
                  Text(environment.apiBaseUrl, style: textTheme.bodyLarge),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            const _SettingsTile(
              icon: Icons.notifications_active_outlined,
              title: 'Notifications',
              subtitle: 'Plan alerts, reminders, and delivery preferences.',
            ),
            const SizedBox(height: AppSpacing.md),
            const _SettingsTile(
              icon: Icons.palette_outlined,
              title: 'Appearance',
              subtitle:
                  'Color tokens and typography now come from one theme layer.',
            ),
            const SizedBox(height: AppSpacing.md),
            const _SettingsTile(
              icon: Icons.shield_outlined,
              title: 'Privacy',
              subtitle:
                  'Authentication and session rules can attach here later.',
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppSurfaceCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: textTheme.titleLarge),
                const SizedBox(height: AppSpacing.xs),
                Text(subtitle, style: textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
