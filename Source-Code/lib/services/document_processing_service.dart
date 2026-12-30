import 'dart:typed_data';

import 'ai_simplifier_service.dart';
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
    this.importantInfo = const [],
    this.deadlines = const [],
    this.requiredActions = const [],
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
    List<String> importantInfo = const [],
    List<String> deadlines = const [],
    List<String> requiredActions = const [],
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
          importantInfo: importantInfo,
          deadlines: deadlines,
          requiredActions: requiredActions,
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
  final List<String> importantInfo;
  final List<String> deadlines;
  final List<String> requiredActions;
  final bool isPartial;
  final String? warningMessage;
  final String? errorMessage;

  /// Simplified content assembled for text-to-speech playback.
  String get audioText {
    final parts = <String>[
      if (summary.trim().isNotEmpty) summary.trim(),
      if (importantInfo.isNotEmpty)
        'Important information: ${importantInfo.join('. ')}',
      if (deadlines.isNotEmpty) 'Deadlines: ${deadlines.join('. ')}',
      if (requiredActions.isNotEmpty)
        'Required actions: ${requiredActions.join('. ')}',
    ];
    return parts.join(' ');
  }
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

    final simplified = await AiSimplifierService.simplify(extractedText);
    final summary = simplified.simplifiedText.isNotEmpty
        ? simplified.simplifiedText
        : _buildSummary(extractedText);
    final importantInfo = _extractImportantInfo(extractedText);
    final deadlines = _extractDeadlines(extractedText);
    final requiredActions = extractRequiredActions(extractedText);

    return ProcessedDocumentResult.success(
      fileName: fileName,
      createdAt: now,
      category: classification.category,
      confidence: classification.confidence,
      extractedText: extractedText,
      summary: summary,
      importantInfo: importantInfo,
      deadlines: deadlines,
      requiredActions: requiredActions,
      isPartial: isPartial,
      warningMessage: warningMessage,
    );
  }

  static List<String> _extractImportantInfo(String text) {
    final sentences = text
        .split(RegExp(r'(?<=[.!?])\s+'))
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
    return sentences.take(3).toList();
  }

  static List<String> _extractDeadlines(String text) {
    final matches = RegExp(
      r'[^.!?]*\b(due|deadline|by|before|within|expires?|renewal)\b[^.!?]*[.!?]?',
      caseSensitive: false,
    ).allMatches(text);
    final list = matches.map((m) => m.group(0)!.trim()).take(3).toList();
    return list.isEmpty ? const ['No explicit deadlines detected.'] : list;
  }

  /// Extracts explicit requirement sentences as checklist items without
  /// inventing instructions. Returns an empty list if none are present.
  static List<String> extractRequiredActions(String text) {
    final matches = RegExp(
      r'[^.!?\n]*\b(must|should|required|need to|submit|sign|pay|verify|complete|review|attach|send|provide)\b[^.!?\n]*[.!?]?',
      caseSensitive: false,
    ).allMatches(text);
    return matches
        .map((m) => m.group(0)!.replaceAll(RegExp(r'\s+'), ' ').trim())
        .where((s) => s.isNotEmpty)
        .take(5)
        .toList();
  }

  static String _buildSummary(String text) {
    final normalized = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (normalized.length <= 180) return normalized;
    return '${normalized.substring(0, 177)}...';
  }
}
