import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

/// A suggestion for an official to check, never an automatic decision.
class MaterialSuggestion {
  final String category;
  final String sizeBand;
  final double confidence;
  final String model;

  const MaterialSuggestion(
    this.category,
    this.sizeBand,
    this.confidence,
    this.model,
  );

  String get auditJson => jsonEncode({
    'category': category,
    'sizeBand': sizeBand,
    'confidence': confidence,
  });
}

MaterialSuggestion? parseMaterialSuggestion(String response, String model) {
  try {
    final body = jsonDecode(response);
    if (body is! Map<String, dynamic> || body['status'] != 'completed') {
      return null;
    }
    final steps = body['steps'];
    if (steps is! List) return null;
    for (final step in steps.reversed) {
      if (step is! Map || step['type'] != 'model_output') continue;
      final content = step['content'];
      if (content is! List) continue;
      for (final part in content) {
        if (part is! Map || part['type'] != 'text' || part['text'] is! String) {
          continue;
        }
        final result = jsonDecode(part['text'] as String);
        if (result is! Map) return null;
        final category = result['category'];
        final size = result['sizeBand'];
        final confidence = result['confidence'];
        if (!{'clean_cd', 'ewaste', 'residual', 'unknown'}.contains(category) ||
            !{'small', 'medium', 'large', 'unknown'}.contains(size) ||
            confidence is! num ||
            !confidence.isFinite ||
            confidence < 0 ||
            confidence > 1) {
          return null;
        }
        return MaterialSuggestion(
          category as String,
          size as String,
          confidence.toDouble(),
          model,
        );
      }
    }
  } catch (_) {
    // Treat malformed model output the same as an unavailable model.
  }
  return null;
}

String? _imageMime(Uint8List bytes) {
  if (bytes.length >= 3 &&
      bytes[0] == 0xff &&
      bytes[1] == 0xd8 &&
      bytes[2] == 0xff) {
    return 'image/jpeg';
  }
  if (bytes.length >= 8 &&
      bytes[0] == 0x89 &&
      bytes[1] == 0x50 &&
      bytes[2] == 0x4e &&
      bytes[3] == 0x47) {
    return 'image/png';
  }
  if (bytes.length >= 12 &&
      ascii.decode(bytes.sublist(0, 4), allowInvalid: true) == 'RIFF' &&
      ascii.decode(bytes.sublist(8, 12), allowInvalid: true) == 'WEBP') {
    return 'image/webp';
  }
  return null;
}

Future<MaterialSuggestion?> suggestMaterial(
  Session session,
  String photoPath,
) async {
  final key = session.passwords['geminiApiKey'];
  if (key == null || key.trim().isEmpty) return null;
  const model = 'gemini-3.8-flash';
  try {
    final image = await session.storage.retrieveFile(
      storageId: 'private',
      path: photoPath,
    );
    if (image.lengthInBytes == 0 || image.lengthInBytes > 8 * 1024 * 1024) {
      return null;
    }
    final bytes = image.buffer.asUint8List(
      image.offsetInBytes,
      image.lengthInBytes,
    );
    final mime = _imageMime(bytes);
    if (mime == null) return null;

    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      final request = await client
          .postUrl(
            Uri.parse(
              'https://generativelanguage.googleapis.com/v1beta/interactions',
            ),
          )
          .timeout(const Duration(seconds: 10));
      request.headers.set('x-goog-api-key', key);
      request.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
      request.headers.set('Api-Revision', '2026-05-20');
      request.write(
        jsonEncode({
          'model': model,
          'store': false,
          'input': [
            {
              'type': 'text',
              'text':
                  'Classify the visible debris for a human municipal reviewer. '
                  'category must be clean_cd (clean construction and demolition), '
                  'ewaste, residual, or unknown. sizeBand must be small, medium, '
                  'large, or unknown. Return unknown when uncertain. Confidence is '
                  'a subjective image-only estimate from 0 to 1, not a calibrated '
                  'probability. Do not infer weight, hazard status, or destination.',
            },
            {
              'type': 'image',
              'data': base64Encode(bytes),
              'mime_type': mime,
            },
          ],
          'response_format': {
            'type': 'text',
            'mime_type': 'application/json',
            'schema': {
              'type': 'object',
              'properties': {
                'category': {
                  'type': 'string',
                  'enum': ['clean_cd', 'ewaste', 'residual', 'unknown'],
                },
                'sizeBand': {
                  'type': 'string',
                  'enum': ['small', 'medium', 'large', 'unknown'],
                },
                'confidence': {'type': 'number'},
              },
              'required': ['category', 'sizeBand', 'confidence'],
            },
          },
        }),
      );
      final response = await request.close().timeout(
        const Duration(seconds: 15),
      );
      if (response.statusCode != HttpStatus.ok) return null;
      final text = await utf8.decoder
          .bind(response)
          .join()
          .timeout(
            const Duration(seconds: 10),
          );
      return parseMaterialSuggestion(text, model);
    } finally {
      client.close(force: true);
    }
  } catch (_) {
    // A model outage must never prevent a public report from being saved.
    return null;
  }
}
