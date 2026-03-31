import 'package:flutter/material.dart';
import 'package:my_app/src/core/design_system/tokens/app_colors.dart';

enum AppToastType { info, success, warning, error }

final class AppToast {
  AppToast._();

  static void show(
    BuildContext context,
    String message, {
    AppToastType type = AppToastType.info,
  }) {
    final messenger = ScaffoldMessenger.of(context);

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          backgroundColor: _backgroundColor(type),
        ),
      );
  }

  static Color _backgroundColor(AppToastType type) {
    switch (type) {
      case AppToastType.success:
        return AppColors.success;
      case AppToastType.warning:
        return AppColors.secondary;
      case AppToastType.error:
        return AppColors.coral;
      case AppToastType.info:
        return AppColors.ink;
    }
  }
}
