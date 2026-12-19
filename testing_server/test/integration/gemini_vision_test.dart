import 'dart:convert';

import 'package:test/test.dart';
import 'package:testing_server/src/dustloop/gemini_vision.dart';

String response(Object suggestion) => jsonEncode({
  'status': 'completed',
  'steps': [
    {
      'type': 'model_output',
      'content': [
        {'type': 'text', 'text': jsonEncode(suggestion)},
      ],
    },
  ],
});

void main() {
  test('accepts a valid image suggestion', () {
    final suggestion = parseMaterialSuggestion(
      response({'category': 'ewaste', 'sizeBand': 'small', 'confidence': 0.75}),
      'test-model',
    );
    expect(suggestion?.category, 'ewaste');
    expect(suggestion?.sizeBand, 'small');
    expect(suggestion?.confidence, 0.75);
  });

  test('rejects invalid or untrusted model output', () {
    expect(parseMaterialSuggestion('not json', 'test-model'), isNull);
    expect(
      parseMaterialSuggestion(
        response({
          'category': 'hazardous',
          'sizeBand': 'small',
          'confidence': 0.8,
        }),
        'test-model',
      ),
      isNull,
    );
    expect(
      parseMaterialSuggestion(
        response({
          'category': 'clean_cd',
          'sizeBand': 'large',
          'confidence': 1.5,
        }),
        'test-model',
      ),
      isNull,
    );
  });
}
