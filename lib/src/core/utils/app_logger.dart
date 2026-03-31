import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:my_app/src/core/config/environment/app_environment.dart';

final class AppLogger {
  AppLogger._();

  static AppEnvironment _environment = AppEnvironment.dev;

  static void init(AppEnvironment environment) {
    _environment = environment;
  }

  static void debug(String message, {Object? data}) {
    if (_environment == AppEnvironment.prod && !kDebugMode) {
      return;
    }

    developer.log(message, name: 'ASTER_DEBUG', error: data, level: 500);
  }

  static void info(String message, {Object? data}) {
    developer.log(message, name: 'ASTER_INFO', error: data, level: 800);
  }

  static void warning(String message, {Object? data}) {
    developer.log(message, name: 'ASTER_WARNING', error: data, level: 900);
  }

  static void error(String message, {Object? error, StackTrace? stackTrace}) {
    developer.log(
      message,
      name: 'ASTER_ERROR',
      error: error,
      stackTrace: stackTrace,
      level: 1000,
    );
  }
}
