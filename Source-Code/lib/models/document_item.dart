class DocumentItem {
  const DocumentItem({
    required this.id,
    required this.title,
    required this.summary,
    required this.category,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String summary;
  final String category;
  final DateTime createdAt;
}
