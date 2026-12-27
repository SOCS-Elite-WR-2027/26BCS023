import 'package:docusimplify/services/document_processing_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('extracts explicit requirements into an actionable checklist', () {
    const text =
        'You must sign page 2. Please submit the form before Friday. The weather is sunny.';

    final actions = DocumentProcessingService.extractRequiredActions(text);

    expect(actions.length, 2);
    expect(actions[0], 'You must sign page 2.');
    expect(actions[1], 'Please submit the form before Friday.');
  });

  test('returns empty checklist without inventing instructions', () {
    const text = 'This is an informational brochure about campus facilities.';

    final actions = DocumentProcessingService.extractRequiredActions(text);

    expect(actions, isEmpty);
  });
}
