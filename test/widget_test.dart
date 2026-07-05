import 'package:flutter_test/flutter_test.dart';
import 'package:truckies/main.dart';

void main() {
  testWidgets('Splash Screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that Splash Screen title and tagline are present
    expect(find.text('Truckies'), findsOneWidget);
    expect(find.text('PRECISION LOGISTICS'), findsOneWidget);
    expect(find.text('INITIALIZING FLEET DATA'), findsOneWidget);

    // Explicitly advance the fake clock to let delayed progress timers trigger and finish
    await tester.pump(const Duration(seconds: 2));
  });
}
