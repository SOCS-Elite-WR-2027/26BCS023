import 'package:docusimplify/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('DocuSimplify renders modern home, 5 tabs, and back navigation',
      (tester) async {
    await tester.pumpWidget(const DocuSimplifyApp());

    expect(find.text('DocuSimplify'), findsAtLeastNWidgets(1));
    expect(find.text('Welcome back! Ready to simplify a document?'), findsOneWidget);
    expect(find.text('Upload Document'), findsOneWidget);
    expect(find.text('Recent Documents'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('How it works'), 200);
    expect(find.text('How it works'), findsOneWidget);

    // Verify 5 navigation destinations
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Upload'), findsOneWidget);
    expect(find.text('My Documents'), findsOneWidget);
    expect(find.text('Results'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);

    // Navigate to Settings tab
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Appearance'), findsOneWidget);

    // Back button should appear and return to Home
    expect(find.byType(BackButton), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byType(BackButton), findsNothing);
  });
}
