// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'autocomplete_helpers.dart';

void main() {
  group('a query moved by typing before it', () {
    test('is not searched again', () {
      fakeAsync((async) {
        final tags = TagTrigger();
        final composer = suggestionsComposer(triggers: [tags]);
        typeText(composer, 'hi #ro');
        async.flushMicrotasks();

        typeText(composer, 'oh hi #ro');
        async.elapse(pastDebounce);

        expect(tags.searched, ['ro']);
      });
    });

    test('keeps its options', () {
      fakeAsync((async) {
        final composer = suggestionsComposer(triggers: [TagTrigger()]);
        typeText(composer, 'hi #ro');
        async.flushMicrotasks();

        typeText(composer, 'oh hi #ro');

        expect(composer.suggestions.value?.options, ['rocket']);
      });
    });

    test('takes its new place', () {
      fakeAsync((async) {
        final composer = suggestionsComposer(triggers: [TagTrigger()]);
        typeText(composer, 'hi #ro');
        async.flushMicrotasks();

        typeText(composer, 'oh hi #ro');

        expect(composer.suggestions.value?.query.range, const TextRange(start: 7, end: 9));
      });
    });

    test('keeps the latest range when an earlier search completes', () {
      fakeAsync((async) {
        final tags = TagTrigger()..gates['ro'] = Completer<void>();
        final composer = suggestionsComposer(triggers: [tags]);
        typeText(composer, 'hi #ro');

        typeText(composer, 'oh hi #ro');
        final query = composer.suggestions.value!.query;
        tags.gates['ro']!.complete();
        async.flushMicrotasks();

        expect(composer.suggestions.value!.query, same(query));
        expect(query.range, const TextRange(start: 7, end: 9));
      });
    });
  });

  group('moving the cursor alone', () {
    test('into a tag opens nothing', () {
      final tags = TagTrigger();
      final composer = suggestionsComposer(triggers: [tags]);
      typeText(composer, 'see #rocket today');

      _moveCursor(composer, 8);

      expect(composer.suggestions.value, isNull);
    });

    test('into a tag starts no search', () {
      final tags = TagTrigger();
      final composer = suggestionsComposer(triggers: [tags]);
      typeText(composer, 'see #rocket today');

      _moveCursor(composer, 8);

      expect(tags.searched, isEmpty);
    });

    test('out of an open query closes the suggestions', () {
      final composer = suggestionsComposer(triggers: [TagTrigger()]);
      typeText(composer, 'go #ro');

      _moveCursor(composer, 1);

      expect(composer.suggestions.value, isNull);
    });

    test('back into the query does not reopen the suggestions', () {
      final composer = suggestionsComposer(triggers: [TagTrigger()]);
      typeText(composer, 'go #ro');
      _moveCursor(composer, 1);

      _moveCursor(composer, 6);

      expect(composer.suggestions.value, isNull);
    });

    test('inside the query, to a shorter one, closes the suggestions', () {
      final composer = suggestionsComposer(triggers: [TagTrigger()]);
      typeText(composer, '#ro');

      _moveCursor(composer, 2);

      expect(composer.suggestions.value, isNull);
    });

    test('then typing opens the suggestions', () {
      final composer = suggestionsComposer(triggers: [TagTrigger()]);
      typeText(composer, '#ro');
      _moveCursor(composer, 2);

      typeText(composer, '#rro', cursor: 3);

      expect(composer.suggestions.value?.query.text, 'rr');
    });

    test('then typing searches at once', () {
      final tags = TagTrigger();
      final composer = suggestionsComposer(triggers: [tags]);
      typeText(composer, '#ro');
      _moveCursor(composer, 2);

      typeText(composer, '#rro', cursor: 3);

      expect(tags.searched, ['ro', 'rr']);
    });

    test('between two copies of the query moves the suggestions to the one before the cursor', () {
      final composer = suggestionsComposer(triggers: [TagTrigger()]);
      typeText(composer, '#ro x #ro');

      _moveCursor(composer, 3);

      expect(composer.suggestions.value?.query.range, const TextRange(start: 1, end: 3));
    });

    test('between two copies of the query starts no search', () {
      final tags = TagTrigger();
      final composer = suggestionsComposer(triggers: [tags]);
      typeText(composer, '#ro x #ro');

      _moveCursor(composer, 3);

      expect(tags.searched, ['ro']);
    });
  });
}

// Moves the cursor to [offset], keeping the text.
void _moveCursor(StreamMessageComposerController composer, int offset) {
  composer.selection = TextSelection.collapsed(offset: offset);
}
