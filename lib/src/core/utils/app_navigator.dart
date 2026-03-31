import 'package:flutter/material.dart';

final class AppNavigator {
  const AppNavigator._();

  static Future<T?> pushNamed<T extends Object?>(
    BuildContext context,
    String routeName,
  ) {
    return Navigator.of(context).pushNamed<T>(routeName);
  }

  static Future<T?> pushReplacementNamed<T extends Object?, TO extends Object?>(
    BuildContext context,
    String routeName,
  ) {
    return Navigator.of(context).pushReplacementNamed<T, TO>(routeName);
  }
}
