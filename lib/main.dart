import 'package:my_app/src/bootstrap/bootstrap.dart';
import 'package:my_app/src/core/config/environment/app_environment.dart';

void main() {
  bootstrap(
    environment: AppEnvironment.fromString(
      const String.fromEnvironment('qa', defaultValue: 'dev'),
    ),
  );
}
