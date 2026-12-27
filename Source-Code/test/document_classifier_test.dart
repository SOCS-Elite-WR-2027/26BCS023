import 'package:docusimplify/services/document_classifier_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('classifies Bank documents', () {
    final result = DocumentClassifierService.classify(
      title: 'Monthly Bank Statement',
      content: 'Account balance, recent transaction history, and IFSC details.',
    );
    expect(result.category, 'Bank');
    expect(result.matchedKeywords, isNotEmpty);
  });

  test('classifies Government documents', () {
    final result = DocumentClassifierService.classify(
      title: 'Passport Renewal',
      content: 'Issued by the Ministry of External Affairs for citizen visa.',
    );
    expect(result.category, 'Government');
  });

  test('classifies Legal documents', () {
    final result = DocumentClassifierService.classify(
      title: 'Residential Lease Agreement',
      content: 'This contract includes arbitration clause and liability terms.',
    );
    expect(result.category, 'Legal');
  });

  test('classifies Education documents', () {
    final result = DocumentClassifierService.classify(
      title: 'Semester Transcript',
      content: 'University degree GPA and completed course syllabus.',
    );
    expect(result.category, 'Education');
  });

  test('falls back to General when no specific category matches', () {
    final result = DocumentClassifierService.classify(
      title: 'Grocery List',
      content: 'Apples, bread, milk, and coffee.',
    );
    expect(result.category, 'General');
  });
}
