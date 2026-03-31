import 'package:flutter/material.dart';

final class LoadingOverlay {
  const LoadingOverlay._();

  static Future<T> during<T>(
    BuildContext context,
    Future<T> Function() task,
  ) async {
    _show(context);
    try {
      return await task();
    } finally {
      if (context.mounted) {
        _hide(context);
      }
    }
  }

  static void _show(BuildContext context) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return const PopScope(
          canPop: false,
          child: Center(child: CircularProgressIndicator()),
        );
      },
    );
  }

  static void _hide(BuildContext context) {
    Navigator.of(context, rootNavigator: true).pop();
  }
}
