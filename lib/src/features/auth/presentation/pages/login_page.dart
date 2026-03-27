import 'package:flutter/material.dart';
import 'package:my_app/src/core/design_system/tokens/app_colors.dart';
import 'package:my_app/src/core/design_system/tokens/app_spacing.dart';
import 'package:my_app/src/core/design_system/widgets/app_primary_button.dart';
import 'package:my_app/src/core/design_system/widgets/app_shell_background.dart';
import 'package:my_app/src/core/design_system/widgets/app_surface_card.dart';
import 'package:my_app/src/core/design_system/widgets/app_text_field.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: AppShellBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: AppSurfaceCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Welcome back', style: textTheme.displaySmall),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Log in to continue your flow, review priorities, and pick up where you left off.',
                        style: textTheme.bodyLarge,
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      const AppTextField(
                        label: 'Work email',
                        hint: 'name@company.com',
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: Icons.alternate_email_rounded,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      const AppTextField(
                        label: 'Password',
                        hint: 'Enter password',
                        obscureText: true,
                        prefixIcon: Icons.lock_outline_rounded,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          child: const Text('Forgot password?'),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AppPrimaryButton(
                        label: 'Log in',
                        icon: Icons.login_rounded,
                        onPressed: () =>
                            Navigator.of(context).pushReplacementNamed('/home'),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: AppColors.line.withValues(alpha: 0.9),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                            ),
                            child: Text('Quick access'),
                          ),
                          Expanded(
                            child: Divider(
                              color: AppColors.line.withValues(alpha: 0.9),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: const [
                          Chip(label: Text('Biometric ready')),
                          Chip(label: Text('SSO compatible')),
                          Chip(label: Text('Secure session')),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
