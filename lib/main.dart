import 'package:my_app/src/bootstrap/bootstrap.dart';
import 'package:my_app/src/core/config/environment/app_environment.dart';

Future<void> main() async {
  await bootstrap(
    environment: AppEnvironment.fromString(
      const String.fromEnvironment('APP_ENV', defaultValue: 'dev'),
    ),
  );
}
