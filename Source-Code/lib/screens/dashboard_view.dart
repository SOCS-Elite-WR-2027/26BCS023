import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../widgets/app_card.dart';
import '../widgets/primary_button.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({
    super.key,
    this.onNavigateToTab,
  });

  final ValueChanged<int>? onNavigateToTab;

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
              Text(
                'Welcome to ${AppConstants.appName}',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppConstants.paddingSm),
              Text(
                AppConstants.appTagline,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppConstants.paddingMd),
              PrimaryButton(
                label: 'Simplify a Document',
                icon: Icons.auto_awesome_rounded,
                onPressed: () => onNavigateToTab?.call(1),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppConstants.paddingMd),
        Text(
          'Quick Actions',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppConstants.paddingSm),
        Row(
          children: [
            Expanded(
              child: AppCard(
                onTap: () => onNavigateToTab?.call(1),
                child: Column(
                  children: [
                    Icon(Icons.upload_file_rounded,
                        color: theme.colorScheme.primary, size: 30),
                    const SizedBox(height: AppConstants.paddingSm),
                    const Text('Upload'),
                  ],
                ),
              ),
            ),
            const SizedBox(width: AppConstants.paddingSm),
            Expanded(
              child: AppCard(
                onTap: () => onNavigateToTab?.call(2),
                child: Column(
                  children: [
                    Icon(Icons.folder_copy_rounded,
                        color: theme.colorScheme.primary, size: 30),
                    const SizedBox(height: AppConstants.paddingSm),
                    const Text('Documents'),
                  ],
                ),
              ),
            ),
            const SizedBox(width: AppConstants.paddingSm),
            Expanded(
              child: AppCard(
                onTap: () => onNavigateToTab?.call(3),
                child: Column(
                  children: [
                    Icon(Icons.summarize_rounded,
                        color: theme.colorScheme.primary, size: 30),
                    const SizedBox(height: AppConstants.paddingSm),
                    const Text('Results'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
