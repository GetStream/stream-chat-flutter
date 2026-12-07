import 'dart:convert';

import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

void main() {
  group('src/api/responses', () {
    test('EmptyResponse', () {
      const jsonExample = '''{"file": "file-url","duration":"0.35ms"}''';
      final response = EmptyResponse.fromJson(json.decode(jsonExample));
      expect(response.duration, isA<String>());
    });
  });
}
