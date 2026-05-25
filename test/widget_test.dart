import 'package:flutter_test/flutter_test.dart';
import 'package:deepguard/main.dart';

void main() {
  testWidgets('DeepGuard App Load Smoke Test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the login page displays on startup
    expect(find.text('Masuk ke Akun'), findsOneWidget);
  });
}
