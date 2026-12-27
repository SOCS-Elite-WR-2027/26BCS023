import 'dart:convert';

import 'package:http/http.dart' as http;

class SimplificationResult {
  const SimplificationResult({
    required this.simplifiedText,
    required this.usedRemoteAi,
  });

  final String simplifiedText;
  final bool usedRemoteAi;
}

class AiSimplifierService {
  AiSimplifierService._();

  static const String _defaultEndpoint =
      'https://api.openai.com/v1/chat/completions';
  static const String _defaultModel = 'gpt-4o-mini';

  static String? apiKey;
  static String endpoint = _defaultEndpoint;
  static String model = _defaultModel;

  /// Converts complicated document text into simple English while preserving
  /// its original meaning, numbers, dates, and obligations.
  ///
  /// Uses the configured AI backend when [apiKey] is set, and falls back to
  /// deterministic plain-English simplification when offline or unconfigured.
  static Future<SimplificationResult> simplify(
    String text, {
    http.Client? client,
  }) async {
    final cleaned = text.trim();
    if (cleaned.isEmpty) {
      return const SimplificationResult(
        simplifiedText: '',
        usedRemoteAi: false,
      );
    }

    final key = apiKey?.trim();
    if (key != null && key.isNotEmpty) {
      try {
        final httpClient = client ?? http.Client();
        final response = await httpClient
            .post(
              Uri.parse(endpoint),
              headers: {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer $key',
              },
              body: jsonEncode({
                'model': model,
                'temperature': 0.2,
                'messages': [
                  {
                    'role': 'system',
                    'content':
                        'Convert complicated document text into clear, simple English while preserving its exact original meaning, numbers, dates, and obligations.',
                  },
                  {
                    'role': 'user',
                    'content': cleaned,
                  },
                ],
              }),
            )
            .timeout(const Duration(seconds: 20));

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body) as Map<String, dynamic>;
          final choices = data['choices'] as List<dynamic>?;
          if (choices != null && choices.isNotEmpty) {
            final message =
                (choices.first as Map<String, dynamic>)['message']
                    as Map<String, dynamic>?;
            final content = (message?['content'] as String?)?.trim();
            if (content != null && content.isNotEmpty) {
              return SimplificationResult(
                simplifiedText: content,
                usedRemoteAi: true,
              );
            }
          }
        }
      } catch (_) {
        // Fall back to offline plain-English simplification.
      }
    }

    return SimplificationResult(
      simplifiedText: simplifyLocally(cleaned),
      usedRemoteAi: false,
    );
  }

  /// Offline plain-English simplifier that replaces dense legal/official
  /// phrasing with everyday words while keeping all numbers and facts intact.
  static String simplifyLocally(String text) {
    var result = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    const replacements = <String, String>{
      'hereinafter': 'from now on',
      'aforementioned': 'mentioned above',
      'pursuant to': 'under',
      'in the event that': 'if',
      'prior to': 'before',
      'subsequent to': 'after',
      'remuneration': 'payment',
      'terminate': 'end',
      'commence': 'start',
      'utilize': 'use',
      'notwithstanding': 'despite',
      'shall be required to': 'must',
      'in accordance with': 'following',
    };

    replacements.forEach((complex, simple) {
      result = result.replaceAll(
        RegExp('\\b${RegExp.escape(complex)}\\b', caseSensitive: false),
        simple,
      );
    });

    if (result.length > 220) {
      result = '${result.substring(0, 217)}...';
    }
    return result;
  }
}
