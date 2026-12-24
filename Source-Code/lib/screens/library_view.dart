import 'package:flutter/material.dart';

import '../widgets/empty_state.dart';
import '../widgets/primary_button.dart';

class LibraryView extends StatelessWidget {
  const LibraryView({super.key});

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.folder_open_outlined,
      title: 'No documents yet',
      message: 'Imported and simplified documents will appear here for offline access.',
      action: PrimaryButton(
        label: 'Import Document',
        icon: Icons.add,
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Document import coming soon.'),
            ),
          );
        },
      ),
    );
  }
}
