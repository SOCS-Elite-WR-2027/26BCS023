import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../widgets/app_card.dart';
import '../widgets/primary_button.dart';

class UploadView extends StatelessWidget {
  const UploadView({
    super.key,
    this.onViewResults,
  });

  final VoidCallback? onViewResults;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(AppConstants.paddingMd),
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.cloud_upload_rounded,
                    color: theme.colorScheme.primary,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Upload Document',
                    style: theme.textTheme.titleLarge,
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.paddingSm),
              Text(
                'Select a PDF, image, or text file from your device to simplify and summarize.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: AppConstants.paddingMd),
              Row(
                children: [
                  Expanded(
                    child: PrimaryButton(
                      label: 'Choose File',
                      icon: Icons.attach_file_rounded,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('File picker will be connected next.'),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: AppConstants.paddingSm),
                  OutlinedButton.icon(
                    onPressed: onViewResults,
                    icon: const Icon(Icons.auto_awesome_rounded),
                    label: const Text('Results'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
