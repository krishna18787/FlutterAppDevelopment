import 'package:flutter/material.dart';
import 'package:my_app/src/features/auth/presentation/pages/login_page.dart';
import 'package:my_app/src/features/home/presentation/pages/home_shell_page.dart';
import 'package:my_app/src/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:my_app/src/features/splash/presentation/pages/splash_page.dart';

final class AppRouter {
  const AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return _page(const SplashPage(), settings);
      case '/onboarding':
        return _page(const OnboardingPage(), settings);
      case '/login':
        return _page(const LoginPage(), settings);
      case '/home':
        return _page(const HomeShellPage(), settings);
      default:
        return _page(const SplashPage(), settings);
    }
  }

  static MaterialPageRoute<dynamic> _page(
    Widget child,
    RouteSettings settings,
  ) {
    return MaterialPageRoute<void>(builder: (_) => child, settings: settings);
  }
}
