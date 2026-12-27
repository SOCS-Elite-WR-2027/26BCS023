import 'dart:typed_data';

import 'document_classifier_service.dart';
import 'ocr_text_extractor_service.dart';
import 'pdf_text_extractor_service.dart';

class ProcessedDocumentResult {
  const ProcessedDocumentResult._({
    required this.isSuccess,
    required this.fileName,
    required this.createdAt,
    this.category = 'General',
    this.confidence = 0.0,
    this.extractedText = '',
    this.summary = '',
    this.isPartial = false,
    this.warningMessage,
    this.errorMessage,
  });

  const ProcessedDocumentResult.success({
    required String fileName,
    required DateTime createdAt,
    required String category,
    required double confidence,
    required String extractedText,
    required String summary,
    bool isPartial = false,
    String? warningMessage,
  }) : this._(
          isSuccess: true,
          fileName: fileName,
          createdAt: createdAt,
          category: category,
          confidence: confidence,
          extractedText: extractedText,
          summary: summary,
          isPartial: isPartial,
          warningMessage: warningMessage,
        );

  const ProcessedDocumentResult.failure({
    required String fileName,
    required DateTime createdAt,
    required String errorMessage,
  }) : this._(
          isSuccess: false,
          fileName: fileName,
          createdAt: createdAt,
          errorMessage: errorMessage,
        );

  final bool isSuccess;
  final String fileName;
  final DateTime createdAt;
  final String category;
  final double confidence;
  final String extractedText;
  final String summary;
  final bool isPartial;
  final String? warningMessage;
  final String? errorMessage;
}

class DocumentProcessingService {
  DocumentProcessingService._();

  static Future<ProcessedDocumentResult> processDocument({
    required String fileName,
    required String extension,
    Uint8List? bytes,
    String? filePath,
  }) async {
    final now = DateTime.now();
    final ext = extension.toLowerCase();

    String extractedText = '';
    bool isPartial = false;
    String? warningMessage;

    if (ext == 'pdf') {
      final pdfResult = PdfTextExtractorService.extractFromBytes(bytes);
      if (!pdfResult.isSuccess) {
        return ProcessedDocumentResult.failure(
          fileName: fileName,
          createdAt: now,
          errorMessage:
              pdfResult.errorMessage ?? 'Unable to extract text from PDF.',
        );
      }
      extractedText = pdfResult.fullText;
    } else if (ext == 'jpg' || ext == 'jpeg' || ext == 'png') {
      final ocrResult =
          await OcrTextExtractorService.extractFromImagePath(filePath);
      if (!ocrResult.isSuccess) {
        return ProcessedDocumentResult.failure(
          fileName: fileName,
          createdAt: now,
          errorMessage:
              ocrResult.errorMessage ?? 'Unable to extract text from image.',
        );
      }
      extractedText = ocrResult.text;
      isPartial = ocrResult.isPartial;
      warningMessage = ocrResult.warningMessage;
    } else {
      return ProcessedDocumentResult.failure(
        fileName: fileName,
        createdAt: now,
        errorMessage: 'Unsupported file format: .$ext',
      );
    }

    final classification = DocumentClassifierService.classify(
      title: fileName,
      content: extractedText,
    );

    final summary = _buildSummary(extractedText);

    return ProcessedDocumentResult.success(
      fileName: fileName,
      createdAt: now,
      category: classification.category,
      confidence: classification.confidence,
      extractedText: extractedText,
      summary: summary,
      isPartial: isPartial,
      warningMessage: warningMessage,
    );
  }

  static String _buildSummary(String text) {
    final normalized = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (normalized.length <= 180) return normalized;
    return '${normalized.substring(0, 177)}...';
  }
}
