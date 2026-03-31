import 'package:flutter/material.dart';
import 'package:my_app/src/app/app.dart';
import 'package:my_app/src/core/design_system/tokens/app_spacing.dart';
import 'package:my_app/src/core/design_system/widgets/app_shell_background.dart';
import 'package:my_app/src/core/design_system/widgets/app_surface_card.dart';
import 'package:my_app/src/core/services/local_storage_service.dart';
import 'package:my_app/src/core/services/network_status_service.dart';
import 'package:my_app/src/shared/extensions/build_context_x.dart';

class SettingsTab extends StatelessWidget {
  const SettingsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final environment = context.environment;
    final selectedLocaleCode = context.appLocale?.languageCode ?? '';

    return AppShellBackground(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            Text(l10n.settingsTitle, style: textTheme.displaySmall),
            SizedBox(height: AppSpacing.sm),
            Text(l10n.settingsDescription, style: textTheme.bodyLarge),
            const SizedBox(height: AppSpacing.lg),
            AppSurfaceCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.currentEnvironment, style: textTheme.bodyMedium),
                  const SizedBox(height: AppSpacing.xs),
                  Text(environment.name, style: textTheme.headlineMedium),
                  const SizedBox(height: AppSpacing.md),
                  Text(environment.apiBaseUrl, style: textTheme.bodyLarge),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            AppSurfaceCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.language, style: textTheme.titleLarge),
                  const SizedBox(height: AppSpacing.xs),
                  Text(l10n.languageSubtitle, style: textTheme.bodyMedium),
                  const SizedBox(height: AppSpacing.md),
                  DropdownButtonFormField<String>(
                    initialValue: selectedLocaleCode,
                    items: [
                      DropdownMenuItem(
                        value: '',
                        child: Text(l10n.systemDefault),
                      ),
                      DropdownMenuItem(value: 'en', child: Text(l10n.english)),
                      DropdownMenuItem(value: 'hi', child: Text(l10n.hindi)),
                    ],
                    onChanged: (value) {
                      context.setAppLocale(
                        value == null || value.isEmpty ? null : Locale(value),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            StreamBuilder<NetworkStatus>(
              stream: NetworkStatusService.watch(),
              initialData: NetworkStatus.online,
              builder: (context, snapshot) {
                final status = snapshot.data ?? NetworkStatus.online;
                return AppSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.networkStatus, style: textTheme.bodyMedium),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        status == NetworkStatus.online
                            ? l10n.online
                            : l10n.offline,
                        style: textTheme.titleLarge,
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: AppSpacing.md),
            AppSurfaceCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.localStorage, style: textTheme.bodyMedium),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    l10n.onboardingStatus(
                      LocalStorageService.getBool(StorageKeys.onboardingSeen)
                          ? l10n.yes
                          : l10n.no,
                    ),
                    style: textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    l10n.loggedInStatus(
                      LocalStorageService.getBool(StorageKeys.isLoggedIn)
                          ? l10n.yes
                          : l10n.no,
                    ),
                    style: textTheme.titleMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            _SettingsTile(
              icon: Icons.notifications_active_outlined,
              title: l10n.notifications,
              subtitle: l10n.notificationsSubtitle,
            ),
            const SizedBox(height: AppSpacing.md),
            _SettingsTile(
              icon: Icons.palette_outlined,
              title: l10n.appearance,
              subtitle: l10n.appearanceSubtitle,
            ),
            const SizedBox(height: AppSpacing.md),
            _SettingsTile(
              icon: Icons.shield_outlined,
              title: l10n.privacy,
              subtitle: l10n.privacySubtitle,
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
