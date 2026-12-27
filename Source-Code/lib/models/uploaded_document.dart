import 'dart:typed_data';

enum UploadStatus {
  uploading,
  completed,
  error,
}

class UploadedDocument {
  const UploadedDocument({
    required this.id,
    required this.name,
    required this.extension,
    required this.sizeBytes,
    this.bytes,
    this.progress = 0.0,
    this.status = UploadStatus.uploading,
    this.errorMessage,
  });

  final String id;
  final String name;
  final String extension;
  final int sizeBytes;
  final Uint8List? bytes;
  final double progress;
  final UploadStatus status;
  final String? errorMessage;

  bool get isImage =>
      extension == 'jpg' || extension == 'jpeg' || extension == 'png';

  bool get isPdf => extension == 'pdf';

  String get formattedSize {
    if (sizeBytes < 1024) return '$sizeBytes B';
    final kb = sizeBytes / 1024;
    if (kb < 1024) return '${kb.toStringAsFixed(1)} KB';
    final mb = kb / 1024;
    return '${mb.toStringAsFixed(2)} MB';
  }

  UploadedDocument copyWith({
    double? progress,
    UploadStatus? status,
    String? errorMessage,
  }) {
    return UploadedDocument(
      id: id,
      name: name,
      extension: extension,
      sizeBytes: sizeBytes,
      bytes: bytes,
      progress: progress ?? this.progress,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
