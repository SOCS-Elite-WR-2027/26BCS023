import 'package:docusimplify/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('DocuSimplify renders 5 tabs and supports back navigation',
      (tester) async {
    await tester.pumpWidget(const DocuSimplifyApp());

    expect(find.text('DocuSimplify'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Upload'), findsNWidgets(2)); // Quick action + nav item
    expect(find.text('My Documents'), findsOneWidget);
    expect(find.text('Results'), findsNWidgets(2)); // Quick action + nav item
    expect(find.text('Settings'), findsOneWidget);

    // Navigate to Settings tab
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Appearance'), findsOneWidget);

    // Back button should appear and return to Home
    expect(find.byType(BackButton), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to DocuSimplify'), findsOneWidget);
    expect(find.byType(BackButton), findsNothing);
  });
}
