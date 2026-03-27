import 'package:flutter/material.dart';
import 'package:my_app/src/app/app.dart';
import 'package:my_app/src/core/config/environment/app_environment.dart';

void   bootstrap({required AppEnvironment environment}) {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp(environment: environment));
}
