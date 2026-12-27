import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../services/document_processing_service.dart';
import '../services/processed_documents_store.dart';
import '../widgets/app_card.dart';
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
    return ValueListenableBuilder<List<ProcessedDocumentResult>>(
      valueListenable: ProcessedDocumentsStore.results,
      builder: (context, items, _) {
        if (items.isEmpty) {
          return EmptyState(
            icon: Icons.summarize_rounded,
            title: 'No results yet',
            message:
                'Upload or scan a document to view its summary, important information, deadlines, and required actions.',
            action: PrimaryButton(
              label: 'Simplify a Document',
              icon: Icons.auto_awesome_rounded,
              onPressed: onUploadTap,
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(AppConstants.paddingMd),
          itemCount: items.length,
          separatorBuilder: (_, __) =>
              const SizedBox(height: AppConstants.paddingMd),
          itemBuilder: (context, index) => _ResultCard(item: items[index]),
        );
      },
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.item});

  final ProcessedDocumentResult item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                item.isSuccess
                    ? Icons.auto_awesome_rounded
                    : Icons.error_outline_rounded,
                color: item.isSuccess ? colors.primary : colors.error,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  item.fileName,
                  style: theme.textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (item.isSuccess)
                Chip(
                  label: Text(item.category),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
          const SizedBox(height: AppConstants.paddingSm),
          if (!item.isSuccess)
            Text(
              item.errorMessage ?? 'Processing failed.',
              style: theme.textTheme.bodyMedium?.copyWith(color: colors.error),
            )
          else ...[
            if (item.isPartial && item.warningMessage != null) ...[
              Text(
                item.warningMessage!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.warning,
                ),
              ),
              const SizedBox(height: AppConstants.paddingSm),
            ],
            _ResultSection(
              icon: Icons.short_text_rounded,
              title: 'Summary',
              items: [item.summary],
            ),
            const Divider(height: 20),
            _ResultSection(
              icon: Icons.info_outline_rounded,
              title: 'Important Information',
              items: item.importantInfo,
            ),
            const Divider(height: 20),
            _ResultSection(
              icon: Icons.event_rounded,
              title: 'Deadlines',
              items: item.deadlines,
            ),
            const Divider(height: 20),
            _ResultSection(
              icon: Icons.checklist_rounded,
              title: 'Required Actions',
              items: item.requiredActions,
            ),
          ],
        ],
      ),
    );
  }
}

class _ResultSection extends StatelessWidget {
  const _ResultSection({
    required this.icon,
    required this.title,
    required this.items,
  });

  final IconData icon;
  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: colors.primary),
            const SizedBox(width: 8),
            Text(
              title,
              style: theme.textTheme.titleSmall?.copyWith(
                color: colors.onSurface,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ...items.map(
          (line) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text('• $line', style: theme.textTheme.bodyMedium),
          ),
        ),
      ],
    );
  }
}
