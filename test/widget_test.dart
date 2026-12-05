import 'package:flutter_test/flutter_test.dart';
import 'package:experiments/main.dart'; // Mee project name "experiments"

void main() {
  testWidgets('Tinkering Lab App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ExperimentMenu());

    // Verify that the menu title exists
    expect(find.text('Tinkering Lab Experiments'), findsOneWidget);
  });
}