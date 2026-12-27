import 'dart:async';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../models/uploaded_document.dart';
import '../widgets/app_card.dart';
import '../widgets/primary_button.dart';
import 'scan_document_screen.dart';

class UploadView extends StatefulWidget {
  const UploadView({
    super.key,
    this.onViewResults,
  });

  final VoidCallback? onViewResults;

  @override
  State<UploadView> createState() => _UploadViewState();
}

class _UploadViewState extends State<UploadView> {
  static const List<String> allowedExtensions = ['pdf', 'jpg', 'jpeg', 'png'];
  static const int maxFileSizeBytes = 15 * 1024 * 1024; // 15 MB

  final List<UploadedDocument> _uploads = [];
  final Map<String, Timer> _timers = {};
  String? _validationError;

  @override
  void dispose() {
    for (final timer in _timers.values) {
      timer.cancel();
    }
    _timers.clear();
    super.dispose();
  }

  Future<void> _pickFiles() async {
    setState(() => _validationError = null);

    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: allowedExtensions,
        allowMultiple: true,
        withData: true,
      );

      if (result == null || result.files.isEmpty) return;

      for (final file in result.files) {
        _processPickedFile(
          name: file.name,
          sizeBytes: file.size,
          extension: (file.extension ?? '').toLowerCase(),
          bytes: file.bytes,
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _validationError = 'Unable to pick file: $e';
      });
    }
  }

  Future<void> _openCameraScanner() async {
    setState(() => _validationError = null);
    final scanned = await Navigator.of(context).push<ScannedDocumentResult>(
      MaterialPageRoute(builder: (_) => const ScanDocumentScreen()),
    );
    if (scanned == null || !mounted) return;
    _processPickedFile(
      name: scanned.name,
      sizeBytes: scanned.sizeBytes,
      extension: 'jpg',
      bytes: scanned.bytes,
    );
  }

  void _processPickedFile({
    required String name,
    required int sizeBytes,
    required String extension,
    Uint8List? bytes,
  }) {
    final ext = extension.isNotEmpty
        ? extension.toLowerCase()
        : (name.contains('.') ? name.split('.').last.toLowerCase() : '');

    if (!allowedExtensions.contains(ext)) {
      setState(() {
        _validationError =
            '"$name" is not supported. Please upload a PDF, JPG, JPEG, or PNG file.';
      });
      return;
    }

    if (sizeBytes <= 0) {
      setState(() {
        _validationError = '"$name" is empty (0 B) and cannot be uploaded.';
      });
      return;
    }

    if (sizeBytes > maxFileSizeBytes) {
      setState(() {
        _validationError =
            '"$name" exceeds the 15 MB limit. Please choose a smaller file.';
      });
      return;
    }

    final id = '${DateTime.now().microsecondsSinceEpoch}_$name';
    final doc = UploadedDocument(
      id: id,
      name: name,
      extension: ext,
      sizeBytes: sizeBytes,
      bytes: bytes,
      progress: 0.1,
      status: UploadStatus.uploading,
    );

    setState(() {
      _uploads.insert(0, doc);
    });

    _startUploadProgress(id);
  }

  void _startUploadProgress(String id) {
    _timers[id]?.cancel();
    _timers[id] = Timer.periodic(const Duration(milliseconds: 120), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      final index = _uploads.indexWhere((d) => d.id == id);
      if (index == -1) {
        timer.cancel();
        return;
      }
      final current = _uploads[index];
      final nextProgress = (current.progress + 0.18).clamp(0.0, 1.0);
      final done = nextProgress >= 1.0;

      setState(() {
        _uploads[index] = current.copyWith(
          progress: nextProgress,
          status: done ? UploadStatus.completed : UploadStatus.uploading,
        );
      });

      if (done) {
        timer.cancel();
        _timers.remove(id);
      }
    });
  }

  void _removeUpload(String id) {
    _timers[id]?.cancel();
    _timers.remove(id);
    setState(() {
      _uploads.removeWhere((d) => d.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListView(
      padding: const EdgeInsets.all(AppConstants.paddingMd),
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.cloud_upload_rounded,
                      color: colors.onPrimaryContainer,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Upload Document',
                          style: theme.textTheme.titleLarge,
                        ),
                        Text(
                          'Supported: PDF, JPG, JPEG, PNG (max 15 MB)',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.paddingMd),
              Row(
                children: [
                  Expanded(
                    child: PrimaryButton(
                      label: 'Choose File',
                      icon: Icons.attach_file_rounded,
                      onPressed: _pickFiles,
                    ),
                  ),
                  const SizedBox(width: AppConstants.paddingSm),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _openCameraScanner,
                      icon: const Icon(Icons.camera_alt_rounded),
                      label: const Text('Scan Camera'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (_validationError != null) ...[
          const SizedBox(height: AppConstants.paddingMd),
          AppCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.error_outline_rounded, color: colors.error),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _validationError!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.error,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded, size: 18),
                  onPressed: () => setState(() => _validationError = null),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          ),
        ],
        if (_uploads.isNotEmpty) ...[
          const SizedBox(height: AppConstants.paddingLg),
          Text(
            'Uploaded Files (${_uploads.length})',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppConstants.paddingSm),
          ..._uploads.map((doc) => _UploadItemCard(
                doc: doc,
                onRemove: () => _removeUpload(doc.id),
                onViewResults: widget.onViewResults,
              )),
        ],
      ],
    );
  }
}

class _UploadItemCard extends StatelessWidget {
  const _UploadItemCard({
    required this.doc,
    required this.onRemove,
    this.onViewResults,
  });

  final UploadedDocument doc;
  final VoidCallback onRemove;
  final VoidCallback? onViewResults;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDone = doc.status == UploadStatus.completed;
    final percent = (doc.progress * 100).round();

    return Padding(
      padding: const EdgeInsets.only(bottom: AppConstants.paddingSm),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _FilePreview(doc: doc),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doc.name,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: colors.onSurface,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${doc.extension.toUpperCase()} • ${doc.formattedSize}',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded, size: 20),
                  onPressed: onRemove,
                  tooltip: 'Remove file',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: doc.progress,
                      minHeight: 6,
                      backgroundColor: colors.surfaceContainerHighest,
                      color: isDone ? AppColors.success : colors.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  isDone ? 'Ready' : '$percent%',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: isDone ? AppColors.success : colors.primary,
                  ),
                ),
              ],
            ),
            if (isDone && onViewResults != null) ...[
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: onViewResults,
                  icon: const Icon(Icons.auto_awesome_rounded, size: 18),
                  label: const Text('View Simplified Result'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _FilePreview extends StatelessWidget {
  const _FilePreview({required this.doc});

  final UploadedDocument doc;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    if (doc.isImage && doc.bytes != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.memory(
          doc.bytes!,
          width: 48,
          height: 48,
          fit: BoxFit.cover,
        ),
      );
    }

    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(
        doc.isPdf ? Icons.picture_as_pdf_rounded : Icons.image_rounded,
        color: doc.isPdf ? AppColors.errorLight : colors.primary,
        size: 26,
      ),
    );
  }
}
