import 'dart:typed_data';

import 'package:syncfusion_flutter_pdf/pdf.dart';

class PdfExtractionResult {
  const PdfExtractionResult._({
    required this.isSuccess,
    this.pages = const [],
    this.fullText = '',
    this.errorMessage,
  });

  const PdfExtractionResult.success({
    required List<String> pages,
    required String fullText,
  }) : this._(
          isSuccess: true,
          pages: pages,
          fullText: fullText,
        );

  const PdfExtractionResult.failure(String message)
      : this._(
          isSuccess: false,
          errorMessage: message,
        );

  final bool isSuccess;
  final List<String> pages;
  final String fullText;
  final String? errorMessage;

  int get pageCount => pages.length;
}

class PdfTextExtractorService {
  PdfTextExtractorService._();

  static PdfExtractionResult extractFromBytes(Uint8List? bytes) {
    if (bytes == null || bytes.isEmpty) {
      return const PdfExtractionResult.failure(
        'This PDF file is empty (0 bytes) and has no readable content.',
      );
    }

    PdfDocument? document;
    try {
      document = PdfDocument(inputBytes: bytes);
      final pageCount = document.pages.count;

      if (pageCount == 0) {
        return const PdfExtractionResult.failure(
          'This PDF has no pages to read.',
        );
      }

      final extractor = PdfTextExtractor(document);
      final pages = <String>[];
      final buffer = StringBuffer();

      for (var i = 0; i < pageCount; i++) {
        final pageText =
            extractor.extractText(startPageIndex: i, endPageIndex: i).trim();
        pages.add(pageText);
        if (pageText.isNotEmpty) {
          if (buffer.isNotEmpty) buffer.writeln('\n');
          buffer.write('--- Page ${i + 1} ---\n$pageText');
        }
      }

      final combined = buffer.toString().trim();
      if (combined.isEmpty) {
        return const PdfExtractionResult.failure(
          'No readable text was found in this PDF. It may be a scanned image.',
        );
      }

      return PdfExtractionResult.success(
        pages: pages,
        fullText: combined,
      );
    } catch (e) {
      final msg = e.toString().toLowerCase();
      if (msg.contains('password') ||
          msg.contains('encrypt') ||
          msg.contains('security')) {
        return const PdfExtractionResult.failure(
          'This PDF is password-protected. Please unlock it and try again.',
        );
      }
      return const PdfExtractionResult.failure(
        'This PDF appears to be corrupted or unreadable. Please try another file.',
      );
    } finally {
      document?.dispose();
    }
  }
}
