import 'package:flutter/material.dart';

import '../widgets/empty_state.dart';
import '../widgets/primary_button.dart';

class MyDocumentsView extends StatelessWidget {
  const MyDocumentsView({
    super.key,
    this.onUploadTap,
  });

  final VoidCallback? onUploadTap;

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.folder_copy_rounded,
      title: 'No documents yet',
      message:
          'Imported and simplified documents will appear here for offline access.',
      action: PrimaryButton(
        label: 'Upload Document',
        icon: Icons.upload_file_rounded,
        onPressed: onUploadTap,
      ),
    );
  }
}
