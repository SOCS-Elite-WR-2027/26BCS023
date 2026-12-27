import 'package:flutter/foundation.dart';

import 'document_processing_service.dart';

/// Shared in-memory store for processed document results.
class ProcessedDocumentsStore {
  ProcessedDocumentsStore._();

  static final ValueNotifier<List<ProcessedDocumentResult>> results =
      ValueNotifier<List<ProcessedDocumentResult>>([]);

  static void addResult(ProcessedDocumentResult result) {
    results.value = [result, ...results.value];
  }
}
