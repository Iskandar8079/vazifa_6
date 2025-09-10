import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:vazifa/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Counter screen integration testi', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    expect(find.text('Count: 0'), findsOneWidget);

    final button = find.byKey(const Key('incrementButton'));
    await tester.tap(button);
    await tester.pumpAndSettle();

    await tester.tap(button);
    await tester.pumpAndSettle();

    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.text('Count: 3'), findsOneWidget);
  });
}
