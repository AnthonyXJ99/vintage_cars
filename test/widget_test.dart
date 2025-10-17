import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:vintaje_cars/main.dart';

void main() {
  testWidgets('Card list smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that our cards are displayed.
    expect(find.text('Card 1'), findsOneWidget);
    expect(find.text('This is the first card.'), findsOneWidget);
    expect(find.text('Card 2'), findsOneWidget);
    expect(find.text('This is the second card.'), findsOneWidget);
    expect(find.text('Card 3'), findsOneWidget);
    expect(find.text('This is the third card.'), findsOneWidget);

    // Tap the "View Description" button and verify that the dialog is shown.
    await tester.tap(find.text('View Description').first);
    await tester.pump();

    // Verify that the dialog is shown.
    expect(find.byType(AlertDialog), findsOneWidget);
  });
}
