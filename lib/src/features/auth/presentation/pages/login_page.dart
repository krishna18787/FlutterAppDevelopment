import 'package:flutter/material.dart';
import 'package:my_app/src/core/design_system/tokens/app_colors.dart';
import 'package:my_app/src/core/design_system/tokens/app_spacing.dart';
import 'package:my_app/src/core/design_system/widgets/app_brand_mark.dart';
import 'package:my_app/src/core/design_system/widgets/app_primary_button.dart';
import 'package:my_app/src/core/design_system/widgets/app_shell_background.dart';
import 'package:my_app/src/core/design_system/widgets/app_surface_card.dart';
import 'package:my_app/src/core/design_system/widgets/app_text_field.dart';
import 'package:my_app/src/core/error/api_error_mapper.dart';
import 'package:my_app/src/core/error/app_failure.dart';
import 'package:my_app/src/core/result/result.dart';
import 'package:my_app/src/core/services/loading_overlay.dart';
import 'package:my_app/src/core/services/local_storage_service.dart';
import 'package:my_app/src/core/services/network_status_service.dart';
import 'package:my_app/src/core/utils/app_logger.dart';
import 'package:my_app/src/core/utils/app_navigator.dart';
import 'package:my_app/src/core/utils/app_toast.dart';
import 'package:my_app/src/core/utils/app_validators.dart';
import 'package:my_app/src/shared/extensions/build_context_x.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  static const _demoEmail = 'krishna@aster.app';
  static const _demoPassword = 'password123';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = context.textTheme;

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
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: AppBrandMark(size: 72),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        l10n.loginWelcomeBack,
                        style: textTheme.displaySmall,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(l10n.loginDescription, style: textTheme.bodyLarge),
                      const SizedBox(height: AppSpacing.xl),
                      AppTextField(
                        label: l10n.workEmail,
                        hint: l10n.workEmailHint,
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: Icons.alternate_email_rounded,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AppTextField(
                        label: l10n.password,
                        hint: l10n.passwordHint,
                        obscureText: true,
                        prefixIcon: Icons.lock_outline_rounded,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            AppLogger.warning('Forgot password tapped');
                            context.showToast(
                              l10n.forgotPasswordNotReady,
                              type: AppToastType.warning,
                            );
                          },
                          child: Text(l10n.forgotPassword),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AppPrimaryButton(
                        label: l10n.login,
                        icon: Icons.login_rounded,
                        onPressed: () async {
                          final result = await LoadingOverlay.during(
                            context,
                            () => _performLogin(l10n.invalidCredentials),
                          );

                          if (!context.mounted) {
                            return;
                          }

                          result.when(
                            success: (_) {
                              AppLogger.info('Login successful');
                              context.showToast(
                                l10n.welcomeBackToast,
                                type: AppToastType.success,
                              );
                              AppNavigator.pushReplacementNamed(
                                context,
                                '/home',
                              );
                            },
                            failure: (failure) {
                              AppLogger.error(
                                'Login failed',
                                error: failure.debugMessage ?? failure.message,
                              );
                              context.showToast(
                                failure.message,
                                type: AppToastType.error,
                              );
                            },
                          );
                        },
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: AppColors.line.withValues(alpha: 0.9),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                            ),
                            child: Text(l10n.quickAccess),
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
                        children: [
                          Chip(label: Text(l10n.biometricReady)),
                          Chip(label: Text(l10n.ssoCompatible)),
                          Chip(label: Text(l10n.secureSession)),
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

  Future<Result<void>> _performLogin(String invalidCredentialsMessage) async {
    try {
      final status = await NetworkStatusService.currentStatus();
      if (status == NetworkStatus.offline) {
        return FailureResult(
          ApiErrorMapper.map(
            const FormatException('Offline mode'),
            statusCode: 0,
          ),
        );
      }

      final isValid =
          AppValidators.isValidEmail(_demoEmail) &&
          AppValidators.isStrongPassword(_demoPassword);

      if (!isValid) {
        return FailureResult(AppFailure(message: invalidCredentialsMessage));
      }

      await Future<void>.delayed(const Duration(milliseconds: 900));
      await LocalStorageService.setBool(StorageKeys.isLoggedIn, true);
      return const Success(null);
    } catch (error, stackTrace) {
      return FailureResult(ApiErrorMapper.map(error, stackTrace: stackTrace));
    }
  }
}
