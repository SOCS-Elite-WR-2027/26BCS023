import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../models/document_item.dart';
import '../widgets/app_card.dart';
import '../widgets/primary_button.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({
    super.key,
    this.onNavigateToTab,
  });

  final ValueChanged<int>? onNavigateToTab;

  static final List<DocumentItem> _recentDocuments = [
    DocumentItem(
      id: '1',
      title: 'Lease Agreement Summary',
      summary: 'Key clauses, monthly rent, and renewal terms.',
      category: 'Legal',
      createdAt: DateTime(2026, 12, 24),
    ),
    DocumentItem(
      id: '2',
      title: 'Health Insurance Policy',
      summary: 'Coverage limits, deductibles, and claim steps.',
      category: 'Finance',
      createdAt: DateTime(2026, 12, 22),
    ),
    DocumentItem(
      id: '3',
      title: 'Semester Project Brief',
      summary: 'Milestones, deliverables, and grading rubric.',
      category: 'Study',
      createdAt: DateTime(2026, 12, 20),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListView(
      padding: const EdgeInsets.all(AppConstants.paddingMd),
      children: [
        // Hero Branding & Welcome Card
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
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.auto_stories_rounded,
                      color: colors.onPrimaryContainer,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppConstants.appName,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'Clear, plain-language summaries',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  Chip(
                    label: const Text('Offline'),
                    avatar: Icon(
                      Icons.offline_bolt_rounded,
                      size: 16,
                      color: colors.primary,
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.paddingMd),
              Text(
                'Welcome back! Ready to simplify a document?',
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: AppConstants.paddingSm),
              Text(
                AppConstants.appTagline,
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: AppConstants.paddingMd),
              SizedBox(
                width: double.infinity,
                child: PrimaryButton(
                  label: 'Upload Document',
                  icon: Icons.upload_file_rounded,
                  onPressed: () => onNavigateToTab?.call(1),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppConstants.paddingLg),

        // Recent Documents Section
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent Documents',
              style: theme.textTheme.titleMedium,
            ),
            TextButton(
              onPressed: () => onNavigateToTab?.call(2),
              child: const Text('View all'),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.paddingSm),
        ..._recentDocuments.map(
          (doc) => Padding(
            padding: const EdgeInsets.only(bottom: AppConstants.paddingSm),
            child: AppCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              onTap: () => onNavigateToTab?.call(3),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.description_rounded,
                      color: colors.primary,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          doc.title,
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          doc.summary,
                          style: theme.textTheme.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Chip(
                    label: Text(doc.category),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppConstants.paddingMd),

        // Simple Instructions Section
        Text(
          'How it works',
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: AppConstants.paddingSm),
        const AppCard(
          child: Column(
            children: [
              _InstructionStep(
                stepNumber: '1',
                title: 'Upload a document',
                description: 'Choose a PDF, image, or text file from your device.',
                icon: Icons.upload_file_rounded,
              ),
              Divider(height: 24),
              _InstructionStep(
                stepNumber: '2',
                title: 'Simplify automatically',
                description: 'Get a clean summary and key takeaways in seconds.',
                icon: Icons.auto_awesome_rounded,
              ),
              Divider(height: 24),
              _InstructionStep(
                stepNumber: '3',
                title: 'Save & revisit offline',
                description: 'Access your simplified documents anytime in My Documents.',
                icon: Icons.folder_copy_rounded,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InstructionStep extends StatelessWidget {
  const _InstructionStep({
    required this.stepNumber,
    required this.title,
    required this.description,
    required this.icon,
  });

  final String stepNumber;
  final String title;
  final String description;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: colors.primaryContainer,
          child: Text(
            stepNumber,
            style: theme.textTheme.labelMedium?.copyWith(
              color: colors.onPrimaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                description,
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Icon(icon, size: 20, color: colors.primary),
      ],
    );
  }
}
