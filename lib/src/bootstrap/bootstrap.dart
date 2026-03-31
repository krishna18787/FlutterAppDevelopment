import 'package:flutter/material.dart';
import 'package:my_app/src/app/app.dart';
import 'package:my_app/src/core/config/environment/app_environment.dart';
import 'package:my_app/src/core/utils/app_logger.dart';
import 'package:my_app/src/core/services/local_storage_service.dart';

Future<void> bootstrap({required AppEnvironment environment}) async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorageService.init();
  AppLogger.init(environment);
  AppLogger.info('Bootstrapping app', data: environment.name);
  runApp(MyApp(environment: environment));
}
