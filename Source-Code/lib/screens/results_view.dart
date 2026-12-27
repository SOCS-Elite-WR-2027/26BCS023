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
                'Simplified summaries, key points, and extracted insights will show up here.',
            action: PrimaryButton(
              label: 'Simplify a Document',
              icon: Icons.auto_awesome_rounded,
              onPressed: onUploadTap,
            ),
          );
        }

        final theme = Theme.of(context);
        final colors = theme.colorScheme;

        return ListView.separated(
          padding: const EdgeInsets.all(AppConstants.paddingMd),
          itemCount: items.length,
          separatorBuilder: (_, __) =>
              const SizedBox(height: AppConstants.paddingSm),
          itemBuilder: (context, index) {
            final item = items[index];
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
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.error,
                      ),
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
                    Text(
                      item.summary,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }
}
