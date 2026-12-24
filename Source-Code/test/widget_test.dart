import 'package:docusimplify/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('DocuSimplify renders home screen and navigation', (tester) async {
    await tester.pumpWidget(const DocuSimplifyApp());

    expect(find.text('DocuSimplify'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Library'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });
}
