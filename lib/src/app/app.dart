import 'package:flutter/material.dart';
import 'package:my_app/src/core/config/environment/app_environment.dart';
import 'package:my_app/src/core/design_system/theme/app_theme.dart';
import 'package:my_app/src/core/navigation/app_router.dart';
import 'package:my_app/src/core/services/local_storage_service.dart';
import 'package:my_app/src/l10n/generated/app_localizations.dart';

class MyApp extends StatefulWidget {
  const MyApp({required this.environment, super.key});

  final AppEnvironment environment;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale? _locale;

  @override
  void initState() {
    super.initState();
    final savedCode = LocalStorageService.getString(
      StorageKeys.selectedLocaleCode,
    );
    _locale = savedCode.isEmpty ? null : Locale(savedCode);
  }

  Future<void> _setLocale(Locale? locale) async {
    if (locale == null) {
      await LocalStorageService.remove(StorageKeys.selectedLocaleCode);
    } else {
      await LocalStorageService.setString(
        StorageKeys.selectedLocaleCode,
        locale.languageCode,
      );
    }

    if (!mounted) {
      return;
    }

    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return EnvironmentScope(
      environment: widget.environment,
      setLocale: _setLocale,
      locale: _locale,
      child: MaterialApp(
        onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        debugShowCheckedModeBanner: widget.environment.enableDebugBanner,
        theme: AppTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: _locale,
        localeResolutionCallback: (locale, supportedLocales) {
          if (locale == null) {
            return supportedLocales.first;
          }

          for (final supportedLocale in supportedLocales) {
            if (supportedLocale.languageCode == locale.languageCode) {
              return supportedLocale;
            }
          }

          return supportedLocales.first;
        },
        onGenerateRoute: AppRouter.onGenerateRoute,
        initialRoute: '/',
      ),
    );
  }
}

class EnvironmentScope extends InheritedWidget {
  const EnvironmentScope({
    required this.environment,
    required this.setLocale,
    required this.locale,
    required super.child,
    super.key,
  });

  final AppEnvironment environment;
  final Future<void> Function(Locale? locale) setLocale;
  final Locale? locale;

  static EnvironmentScope scopeOf(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<EnvironmentScope>();
    assert(scope != null, 'EnvironmentScope not found.');
    return scope!;
  }

  @override
  bool updateShouldNotify(EnvironmentScope oldWidget) {
    return environment != oldWidget.environment || locale != oldWidget.locale;
  }
}

extension EnvironmentScopeX on BuildContext {
  AppEnvironment get environment => EnvironmentScope.scopeOf(this).environment;

  Locale? get appLocale => EnvironmentScope.scopeOf(this).locale;

  Future<void> setAppLocale(Locale? locale) {
    return EnvironmentScope.scopeOf(this).setLocale(locale);
  }
}
