import 'package:flutter/material.dart';
import 'package:my_app/src/core/config/environment/app_environment.dart';
import 'package:my_app/src/core/design_system/theme/app_theme.dart';
import 'package:my_app/src/core/navigation/app_router.dart';

class MyApp extends StatelessWidget {
  const MyApp({required this.environment, super.key});

  final AppEnvironment environment;

  @override
  Widget build(BuildContext context) {
    return EnvironmentScope(
      environment: environment,
      child: MaterialApp(
        title: 'Aster',
        debugShowCheckedModeBanner: environment.enableDebugBanner,
        theme: AppTheme.light(),
        onGenerateRoute: AppRouter.onGenerateRoute,
        initialRoute: '/',
      ),
    );
  }
}

class EnvironmentScope extends InheritedWidget {
  const EnvironmentScope({
    required this.environment,
    required super.child,
    super.key,
  });

  final AppEnvironment environment;

  static AppEnvironment of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<EnvironmentScope>();
    assert(scope != null, 'EnvironmentScope not found.');
    return scope!.environment;
  }

  @override
  bool updateShouldNotify(EnvironmentScope oldWidget) {
    return environment != oldWidget.environment;
  }
}

extension EnvironmentScopeX on BuildContext {
  AppEnvironment get environment => EnvironmentScope.of(this);
}
