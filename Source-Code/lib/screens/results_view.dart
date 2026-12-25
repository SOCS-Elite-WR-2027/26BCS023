import 'package:flutter/material.dart';

import '../widgets/empty_state.dart';
import '../widgets/primary_button.dart';

class ResultsView extends StatelessWidget {
  const ResultsView({
    super.key,
    this.onUploadTap,
  });

  final VoidCallback? onUploadTap;

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.summarize_rounded,
      title: 'No results yet',
      message:
          'Simplified summaries, key points, and extracted insights will show up here.',
      action: PrimaryButton(
        label: 'Simplify a Document',
        icon: Icons.auto_awesome_rounded,
        onPressed: onUploadTap,
      ),
    );
  }
}
