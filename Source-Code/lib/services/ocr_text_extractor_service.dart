import 'package:flutter/foundation.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class OcrExtractionResult {
  const OcrExtractionResult._({
    required this.isSuccess,
    this.isPartial = false,
    this.text = '',
    this.blockCount = 0,
    this.warningMessage,
    this.errorMessage,
  });

  const OcrExtractionResult.success({
    required String text,
    required int blockCount,
  }) : this._(
          isSuccess: true,
          text: text,
          blockCount: blockCount,
        );

  const OcrExtractionResult.partial({
    required String text,
    required int blockCount,
    required String warningMessage,
  }) : this._(
          isSuccess: true,
          isPartial: true,
          text: text,
          blockCount: blockCount,
          warningMessage: warningMessage,
        );

  const OcrExtractionResult.failure(String message)
      : this._(
          isSuccess: false,
          errorMessage: message,
        );

  final bool isSuccess;
  final bool isPartial;
  final String text;
  final int blockCount;
  final String? warningMessage;
  final String? errorMessage;
}

class OcrTextExtractorService {
  OcrTextExtractorService._();

  static Future<OcrExtractionResult> extractFromImagePath(
    String? imagePath,
  ) async {
    if (imagePath == null || imagePath.trim().isEmpty) {
      return const OcrExtractionResult.failure(
        'No image was provided for text recognition.',
      );
    }

    if (kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.android &&
            defaultTargetPlatform != TargetPlatform.iOS)) {
      return const OcrExtractionResult.failure(
        'On-device OCR is supported on Android and iOS devices.',
      );
    }

    final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
    try {
      final inputImage = InputImage.fromFilePath(imagePath);
      final recognized = await recognizer.processImage(inputImage);
      return evaluateRecognizedText(
        recognized.text,
        blockCount: recognized.blocks.length,
      );
    } catch (e) {
      return const OcrExtractionResult.failure(
        'Unable to read text from this image. Please try a clearer photo.',
      );
    } finally {
      await recognizer.close();
    }
  }

  /// Evaluates raw OCR output for empty, unclear, or incomplete text.
  static OcrExtractionResult evaluateRecognizedText(
    String rawText, {
    int blockCount = 1,
  }) {
    final cleaned = rawText.trim();
    if (cleaned.isEmpty) {
      return const OcrExtractionResult.failure(
        'No readable text was detected. Please retake the photo in better lighting and hold the camera steady.',
      );
    }

    final alphanumericCount =
        RegExp(r'[a-zA-Z0-9]').allMatches(cleaned).length;
    final clarityRatio = alphanumericCount / cleaned.length;

    if (cleaned.length < 15 || clarityRatio < 0.45) {
      return OcrExtractionResult.partial(
        text: cleaned,
        blockCount: blockCount,
        warningMessage:
            'The image appears unclear or partially cut off. Extracted text may be incomplete—consider retaking for better results.',
      );
    }

    return OcrExtractionResult.success(
      text: cleaned,
      blockCount: blockCount,
    );
  }
}
