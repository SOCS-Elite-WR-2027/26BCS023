import 'dart:typed_data';

import 'package:docusimplify/services/pdf_text_extractor_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

void main() {
  test('extracts readable text from a multi-page PDF', () async {
    final doc = PdfDocument();
    doc.pages.add().graphics.drawString(
          'Hello Page One',
          PdfStandardFont(PdfFontFamily.helvetica, 14),
        );
    doc.pages.add().graphics.drawString(
          'Hello Page Two',
          PdfStandardFont(PdfFontFamily.helvetica, 14),
        );
    final bytes = Uint8List.fromList(await doc.save());
    doc.dispose();

    final result = PdfTextExtractorService.extractFromBytes(bytes);

    expect(result.isSuccess, isTrue);
    expect(result.pageCount, 2);
    expect(result.fullText, contains('Hello Page One'));
    expect(result.fullText, contains('Hello Page Two'));
  });

  test('returns friendly error for empty PDF bytes', () {
    final result = PdfTextExtractorService.extractFromBytes(Uint8List(0));

    expect(result.isSuccess, isFalse);
    expect(result.errorMessage, contains('empty'));
  });

  test('returns friendly error for corrupted PDF bytes', () {
    final corrupted = Uint8List.fromList([1, 2, 3, 4, 5, 6]);
    final result = PdfTextExtractorService.extractFromBytes(corrupted);

    expect(result.isSuccess, isFalse);
    expect(result.errorMessage, contains('corrupted'));
  });
}
