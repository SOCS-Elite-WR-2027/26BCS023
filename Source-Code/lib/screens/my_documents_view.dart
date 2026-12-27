import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../models/document_item.dart';
import '../widgets/app_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/primary_button.dart';

class MyDocumentsView extends StatefulWidget {
  const MyDocumentsView({
    super.key,
    this.onUploadTap,
  });

  final VoidCallback? onUploadTap;

  @override
  State<MyDocumentsView> createState() => _MyDocumentsViewState();
}

class _MyDocumentsViewState extends State<MyDocumentsView> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'All';

  static const List<String> _categories = [
    'All',
    'Legal',
    'Finance',
    'Study',
    'Medical',
  ];

  final List<DocumentItem> _documents = [
    DocumentItem(
      id: '1',
      title: 'Lease Agreement Summary',
      summary:
          '12-month residential lease with monthly rent due on the 1st, 30-day renewal notice, and standard maintenance terms.',
      category: 'Legal',
      createdAt: DateTime(2026, 12, 24),
    ),
    DocumentItem(
      id: '2',
      title: 'Health Insurance Policy',
      summary:
          'Annual coverage up to \$50,000, \$500 deductible, cashless network hospitals, and 15-day claim submission window.',
      category: 'Finance',
      createdAt: DateTime(2026, 12, 22),
    ),
    DocumentItem(
      id: '3',
      title: 'Semester Project Brief',
      summary:
          'Capstone milestones, architecture deliverables, weekly checkpoints, and final presentation rubric.',
      category: 'Study',
      createdAt: DateTime(2026, 12, 20),
    ),
    DocumentItem(
      id: '4',
      title: 'Annual Lab Report',
      summary:
          'Routine blood panel results within normal reference ranges; follow-up recommended in 12 months.',
      category: 'Medical',
      createdAt: DateTime(2026, 12, 18),
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<DocumentItem> get _filteredDocuments {
    final query = _searchQuery.trim().toLowerCase();
    return _documents.where((doc) {
      final matchesCategory =
          _selectedCategory == 'All' || doc.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          doc.title.toLowerCase().contains(query) ||
          doc.summary.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  void _openDocument(DocumentItem doc) {
    final theme = Theme.of(context);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            AppConstants.paddingMd,
            0,
            AppConstants.paddingMd,
            AppConstants.paddingLg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Chip(
                    label: Text(doc.category),
                    visualDensity: VisualDensity.compact,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _formatDate(doc.createdAt),
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.paddingSm),
              Text(doc.title, style: theme.textTheme.titleLarge),
              const SizedBox(height: AppConstants.paddingSm),
              Text(doc.summary, style: theme.textTheme.bodyLarge),
              const SizedBox(height: AppConstants.paddingMd),
              SizedBox(
                width: double.infinity,
                child: PrimaryButton(
                  label: 'Close',
                  icon: Icons.check_rounded,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _deleteDocument(DocumentItem doc) {
    final index = _documents.indexWhere((d) => d.id == doc.id);
    if (index == -1) return;

    setState(() {
      _documents.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Deleted "${doc.title}"'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            if (!mounted) return;
            setState(() {
              _documents.insert(index.clamp(0, _documents.length), doc);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final filtered = _filteredDocuments;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppConstants.paddingMd,
            AppConstants.paddingMd,
            AppConstants.paddingMd,
            AppConstants.paddingSm,
          ),
          child: TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _searchQuery = value),
            decoration: InputDecoration(
              hintText: 'Search documents...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                    )
                  : null,
            ),
          ),
        ),
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingMd,
            ),
            itemCount: _categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final category = _categories[index];
              final selected = category == _selectedCategory;
              return ChoiceChip(
                label: Text(category),
                selected: selected,
                onSelected: (_) {
                  setState(() => _selectedCategory = category);
                },
              );
            },
          ),
        ),
        const SizedBox(height: AppConstants.paddingSm),
        Expanded(
          child: filtered.isEmpty
              ? EmptyState(
                  icon: Icons.folder_off_rounded,
                  title: _documents.isEmpty
                      ? 'No documents yet'
                      : 'No matching documents',
                  message: _documents.isEmpty
                      ? 'Upload a document to see it saved here.'
                      : 'Try clearing your search or selecting another category.',
                  action: _documents.isEmpty
                      ? PrimaryButton(
                          label: 'Upload Document',
                          icon: Icons.upload_file_rounded,
                          onPressed: widget.onUploadTap,
                        )
                      : OutlinedButton.icon(
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              _searchQuery = '';
                              _selectedCategory = 'All';
                            });
                          },
                          icon: const Icon(Icons.filter_alt_off_rounded),
                          label: const Text('Clear Filters'),
                        ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(AppConstants.paddingMd),
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: AppConstants.paddingSm),
                  itemBuilder: (context, index) {
                    final doc = filtered[index];
                    return AppCard(
                      onTap: () => _openDocument(doc),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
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
                                      style: theme.textTheme.titleMedium,
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${doc.category} • ${_formatDate(doc.createdAt)}',
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: Icon(
                                  Icons.delete_outline_rounded,
                                  color: colors.error,
                                ),
                                tooltip: 'Delete document',
                                onPressed: () => _deleteDocument(doc),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            doc.summary,
                            style: theme.textTheme.bodyMedium,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
