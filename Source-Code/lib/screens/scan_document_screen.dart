import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../core/constants/app_constants.dart';
import '../widgets/app_card.dart';
import '../widgets/primary_button.dart';

class ScannedDocumentResult {
  const ScannedDocumentResult({
    required this.name,
    required this.bytes,
    required this.sizeBytes,
  });

  final String name;
  final Uint8List bytes;
  final int sizeBytes;
}

class ScanDocumentScreen extends StatefulWidget {
  const ScanDocumentScreen({super.key});

  @override
  State<ScanDocumentScreen> createState() => _ScanDocumentScreenState();
}

class _ScanDocumentScreenState extends State<ScanDocumentScreen> {
  final ImagePicker _picker = ImagePicker();
  String? _imagePath;
  Uint8List? _imageBytes;
  String? _errorMessage;
  bool _isBusy = false;

  Future<void> _captureFromCamera() async {
    setState(() {
      _isBusy = true;
      _errorMessage = null;
    });

    try {
      final picked = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 92,
      );
      if (picked == null) {
        if (mounted) setState(() => _isBusy = false);
        return;
      }
      final bytes = await picked.readAsBytes();
      if (!mounted) return;
      setState(() {
        _imagePath = picked.path;
        _imageBytes = bytes;
        _isBusy = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Camera capture failed: $e';
        _isBusy = false;
      });
    }
  }

  Future<void> _cropImage() async {
    if (_imagePath == null) return;
    setState(() {
      _isBusy = true;
      _errorMessage = null;
    });

    try {
      final colors = Theme.of(context).colorScheme;
      final cropped = await ImageCropper().cropImage(
        sourcePath: _imagePath!,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Crop Document',
            toolbarColor: colors.primary,
            toolbarWidgetColor: colors.onPrimary,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false,
          ),
          WebUiSettings(
            context: context,
          ),
        ],
      );

      if (cropped == null) {
        if (mounted) setState(() => _isBusy = false);
        return;
      }

      final bytes = await cropped.readAsBytes();
      if (!mounted) return;
      setState(() {
        _imagePath = cropped.path;
        _imageBytes = bytes;
        _isBusy = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Unable to crop image: $e';
        _isBusy = false;
      });
    }
  }

  void _acceptScan() {
    final bytes = _imageBytes;
    if (bytes == null) return;
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    Navigator.of(context).pop(
      ScannedDocumentResult(
        name: 'scan_$timestamp.jpg',
        bytes: bytes,
        sizeBytes: bytes.length,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final hasImage = _imageBytes != null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan Document'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMd),
          child: Column(
            children: [
              if (_errorMessage != null) ...[
                AppCard(
                  child: Row(
                    children: [
                      Icon(Icons.error_outline_rounded, color: colors.error),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          _errorMessage!,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.error,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppConstants.paddingMd),
              ],
              Expanded(
                child: AppCard(
                  padding: const EdgeInsets.all(AppConstants.paddingMd),
                  child: hasImage
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.memory(
                            _imageBytes!,
                            fit: BoxFit.contain,
                            width: double.infinity,
                          ),
                        )
                      : Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: colors.primaryContainer,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.document_scanner_rounded,
                                  size: 44,
                                  color: colors.onPrimaryContainer,
                                ),
                              ),
                              const SizedBox(height: AppConstants.paddingMd),
                              Text(
                                'Capture a Document',
                                style: theme.textTheme.titleLarge,
                              ),
                              const SizedBox(height: AppConstants.paddingSm),
                              Text(
                                'Use your camera to scan a page, then crop and accept it.',
                                style: theme.textTheme.bodyMedium,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                ),
              ),
              const SizedBox(height: AppConstants.paddingMd),
              if (!hasImage)
                SizedBox(
                  width: double.infinity,
                  child: PrimaryButton(
                    label: _isBusy ? 'Opening Camera...' : 'Capture Photo',
                    icon: Icons.camera_alt_rounded,
                    onPressed: _isBusy ? null : _captureFromCamera,
                  ),
                )
              else
                Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _isBusy ? null : _captureFromCamera,
                            icon: const Icon(Icons.refresh_rounded),
                            label: const Text('Retake'),
                          ),
                        ),
                        const SizedBox(width: AppConstants.paddingSm),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _isBusy ? null : _cropImage,
                            icon: const Icon(Icons.crop_rounded),
                            label: const Text('Crop'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppConstants.paddingSm),
                    SizedBox(
                      width: double.infinity,
                      child: PrimaryButton(
                        label: 'Accept Scan',
                        icon: Icons.check_circle_rounded,
                        onPressed: _isBusy ? null : _acceptScan,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
