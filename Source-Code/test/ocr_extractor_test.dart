import 'package:docusimplify/services/ocr_text_extractor_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('returns failure when OCR finds no text', () {
    final result = OcrTextExtractorService.evaluateRecognizedText('   ');

    expect(result.isSuccess, isFalse);
    expect(result.errorMessage, contains('No readable text'));
  });

  test('returns partial warning for unclear or incomplete text', () {
    final result = OcrTextExtractorService.evaluateRecognizedText('@@## !! ??');

    expect(result.isSuccess, isTrue);
    expect(result.isPartial, isTrue);
    expect(result.warningMessage, contains('unclear or partially cut off'));
  });

  test('returns success for clear multi-word document text', () {
    final result = OcrTextExtractorService.evaluateRecognizedText(
      'This is a clear rental agreement summary for 12 months.',
      blockCount: 2,
    );

    expect(result.isSuccess, isTrue);
    expect(result.isPartial, isFalse);
    expect(result.blockCount, 2);
  });
}
