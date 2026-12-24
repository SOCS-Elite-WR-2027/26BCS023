import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../widgets/app_card.dart';
import '../widgets/primary_button.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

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
                icon: Icons.auto_awesome,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Document simplification flow coming soon.'),
                    ),
                  );
                },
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
                onTap: () {},
                child: Column(
                  children: [
                    Icon(Icons.document_scanner_outlined,
                        color: theme.colorScheme.primary, size: 32),
                    const SizedBox(height: AppConstants.paddingSm),
                    const Text('Scan'),
                  ],
                ),
              ),
            ),
            const SizedBox(width: AppConstants.paddingSm),
            Expanded(
              child: AppCard(
                onTap: () {},
                child: Column(
                  children: [
                    Icon(Icons.upload_file_outlined,
                        color: theme.colorScheme.primary, size: 32),
                    const SizedBox(height: AppConstants.paddingSm),
                    const Text('Import'),
                  ],
                ),
              ),
            ),
            const SizedBox(width: AppConstants.paddingSm),
            Expanded(
              child: AppCard(
                onTap: () {},
                child: Column(
                  children: [
                    Icon(Icons.summarize_outlined,
                        color: theme.colorScheme.primary, size: 32),
                    const SizedBox(height: AppConstants.paddingSm),
                    const Text('Summary'),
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
