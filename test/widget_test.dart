import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/src/app/app.dart';
import 'package:my_app/src/core/config/environment/app_environment.dart';

void main() {
  testWidgets('renders splash screen with environment label', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp(environment: AppEnvironment.dev));

    expect(find.text('Aster'), findsOneWidget);
    expect(find.text('DEV'), findsOneWidget);
    expect(find.text('Plan smart. Move faster.'), findsOneWidget);
  });
}
