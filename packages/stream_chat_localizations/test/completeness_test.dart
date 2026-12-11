import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_localizations/stream_chat_localizations.dart';

// Every string has a US English default, so the compiler cannot catch a locale
// that misses one; these tests read each locale's source instead.
void main() {
  late Set<String> strings;
  late Set<String> accessibilityStrings;

  setUpAll(() {
    strings = _declaredStrings(
      _flutterSource('translations.dart'),
      'Translations',
    );
    accessibilityStrings = _declaredStrings(
      _flutterSource('accessibility_translations.dart'),
      'AccessibilityTranslations',
    );
  });

  test('reads the declared strings from the stream_chat_flutter source', () {
    expect(strings, contains('launchUrlError'));
    expect(accessibilityStrings, contains('sendMessageTooltip'));
  });

  final translatedLanguages = kStreamChatSupportedLanguages.where((it) => it != 'en');

  for (final language in translatedLanguages) {
    test('$language overrides every string', () {
      final source = File('lib/src/stream_chat_localizations_$language.dart').readAsStringSync();
      final accessibilityStart = source.indexOf('class _AccessibilityTranslations');

      final overridden = _overriddenMembers(source.substring(0, accessibilityStart));
      expect(strings.difference(overridden), isEmpty);
    });

    test('$language overrides every accessibility string', () {
      final source = File('lib/src/stream_chat_localizations_$language.dart').readAsStringSync();
      final accessibilityStart = source.indexOf('class _AccessibilityTranslations');

      final overridden = _overriddenMembers(source.substring(accessibilityStart));
      expect(accessibilityStrings.difference(overridden), isEmpty);
    });
  }
}

// Reads [file] from the sibling stream_chat_flutter package in this repo.
String _flutterSource(String file) {
  return File('../stream_chat_flutter/lib/src/localization/$file').readAsStringSync();
}

final _member = RegExp(r'^  (?:String|AccessibilityTranslations)\??\s+(?:get\s+)?(\w+)');
final _override = RegExp(r'@override\s+(?:String|AccessibilityTranslations)\??\s+(?:get\s+)?(\w+)');

// The public, non-deprecated strings declared on `abstract class [className]`.
Set<String> _declaredStrings(String source, String className) {
  final start = source.indexOf('abstract class $className ');
  final end = source.indexOf('\n}\n', start);
  final lines = source.substring(start, end).split('\n');

  final names = <String>{};
  var deprecated = false;
  for (final line in lines) {
    if (line.startsWith('  @Deprecated')) deprecated = true;
    final match = _member.firstMatch(line);
    if (match == null) continue;
    final name = match.group(1)!;
    if (!deprecated && !name.startsWith('_')) names.add(name);
    deprecated = false;
  }
  return names;
}

Set<String> _overriddenMembers(String source) {
  return {for (final match in _override.allMatches(source)) match.group(1)!};
}
