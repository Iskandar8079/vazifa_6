import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vazifa/main.dart'; 

void main() {
  testWidgets('Tugma bosilganda count oshishi kerak', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Count: 0'), findsOneWidget);

    await tester.tap(find.byKey(const Key('incrementButton')));
    await tester.pump();

    expect(find.text('Count: 1'), findsOneWidget);
  });
}
