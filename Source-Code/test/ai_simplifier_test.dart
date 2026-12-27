import 'package:docusimplify/services/ai_simplifier_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('simplifies complex legal phrasing while preserving numbers and dates',
      () async {
    const complexText =
        'Pursuant to this agreement, the tenant shall be required to pay \$1,200 prior to May 1, 2027.';

    final result = await AiSimplifierService.simplify(complexText);

    expect(result.simplifiedText, contains('under'));
    expect(result.simplifiedText, contains('must'));
    expect(result.simplifiedText, contains('before'));
    expect(result.simplifiedText, contains('\$1,200'));
    expect(result.simplifiedText, contains('May 1, 2027'));
  });
}
