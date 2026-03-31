import 'package:flutter/material.dart';
import 'package:my_app/src/core/design_system/tokens/app_colors.dart';
import 'package:my_app/src/core/design_system/tokens/app_spacing.dart';
import 'package:my_app/src/core/design_system/widgets/app_shell_background.dart';
import 'package:my_app/src/core/design_system/widgets/app_surface_card.dart';
import 'package:my_app/src/l10n/generated/app_localizations.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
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
                  Text(l10n.profileName, style: textTheme.headlineSmall),
                  const SizedBox(height: AppSpacing.xs),
                  Text(l10n.profileRole, style: textTheme.bodyLarge),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: AppSpacing.sm,
                    children: [
                      Chip(label: Text(l10n.skillUiSystems)),
                      Chip(label: Text(l10n.skillFlutter)),
                      Chip(label: Text(l10n.skillStrategy)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            _ProfileInfoTile(title: l10n.email, value: 'krishna@aster.app'),
            const SizedBox(height: AppSpacing.md),
            _ProfileInfoTile(title: l10n.team, value: l10n.teamValue),
            const SizedBox(height: AppSpacing.md),
            _ProfileInfoTile(title: l10n.location, value: l10n.locationValue),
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
