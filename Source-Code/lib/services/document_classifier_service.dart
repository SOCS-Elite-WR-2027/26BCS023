class ClassificationResult {
  const ClassificationResult({
    required this.category,
    required this.confidence,
    this.matchedKeywords = const [],
  });

  final String category;
  final double confidence;
  final List<String> matchedKeywords;
}

class DocumentClassifierService {
  DocumentClassifierService._();

  static const List<String> categories = [
    'Bank',
    'Government',
    'Legal',
    'Education',
    'General',
  ];

  static const Map<String, List<String>> _keywordMap = {
    'Bank': [
      'bank',
      'account',
      'ifsc',
      'iban',
      'swift',
      'loan',
      'emi',
      'mortgage',
      'credit card',
      'debit card',
      'statement',
      'balance',
      'transaction',
      'interest rate',
      'deposit',
      'withdrawal',
    ],
    'Government': [
      'government',
      'ministry',
      'passport',
      'aadhaar',
      'pan card',
      'ssn',
      'tax',
      'irs',
      'municipal',
      'federal',
      'license',
      'permit',
      'citizen',
      'visa',
      'voter',
      'gazette',
    ],
    'Legal': [
      'agreement',
      'contract',
      'lease',
      'clause',
      'hereby',
      'indemnify',
      'liability',
      'jurisdiction',
      'arbitration',
      'court',
      'plaintiff',
      'defendant',
      'attorney',
      'affidavit',
      'notary',
      'terms and conditions',
    ],
    'Education': [
      'university',
      'college',
      'school',
      'semester',
      'syllabus',
      'transcript',
      'grade',
      'gpa',
      'exam',
      'assignment',
      'tuition',
      'scholarship',
      'degree',
      'diploma',
      'curriculum',
      'student',
    ],
  };

  static ClassificationResult classify({
    String title = '',
    required String content,
  }) {
    final combined = '${title.toLowerCase()} ${content.toLowerCase()}'.trim();
    if (combined.isEmpty) {
      return const ClassificationResult(
        category: 'General',
        confidence: 0.5,
      );
    }

    String bestCategory = 'General';
    int bestScore = 0;
    List<String> bestMatches = const [];

    _keywordMap.forEach((category, keywords) {
      final matches = <String>[];
      for (final kw in keywords) {
        if (combined.contains(kw)) {
          matches.add(kw);
        }
      }
      if (matches.length > bestScore) {
        bestScore = matches.length;
        bestCategory = category;
        bestMatches = matches;
      }
    });

    if (bestScore == 0) {
      return const ClassificationResult(
        category: 'General',
        confidence: 0.6,
      );
    }

    final confidence = (0.55 + (bestScore * 0.1)).clamp(0.0, 0.99);
    return ClassificationResult(
      category: bestCategory,
      confidence: confidence,
      matchedKeywords: bestMatches,
    );
  }
}
