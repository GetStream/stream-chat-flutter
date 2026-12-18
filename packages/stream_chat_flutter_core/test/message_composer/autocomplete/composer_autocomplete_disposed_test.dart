// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';

import 'autocomplete_helpers.dart';

void main() {
  group('when the composer is disposed', () {
    test('with a search under way keeps the suggestions as they were', () {
      fakeAsync((async) {
        final tags = TagTrigger()..gates['ro'] = Completer<void>();
        final composer = suggestionsComposer(triggers: [tags], dispose: false);
        typeText(composer, '#ro');

        composer.dispose();
        tags.gates['ro']!.complete();
        async.flushMicrotasks();

        expect(composer.suggestions.value?.isLoading, isTrue);
      });
    });

    test('ignores a dismissal', () {
      final composer = suggestionsComposer(triggers: [TagTrigger()], dispose: false);
      typeText(composer, '#ro');
      composer.dispose();

      expect(composer.dismissSuggestions, returnsNormally);
    });

    test('does not write an accepted suggestion to the disposed text field', () {
      final composer = suggestionsComposer(triggers: [TagTrigger()], dispose: false);
      typeText(composer, '#ro');
      composer.dispose();

      expect(() => composer.acceptSuggestion('rocket'), returnsNormally);
      expect(composer.text, '#ro');
    });

    test('searches nothing more once a pending debounce passes', () {
      fakeAsync((async) {
        final tags = TagTrigger();
        final composer = suggestionsComposer(triggers: [tags], dispose: false);
        typeText(composer, '#r');
        typeText(composer, '#ro');

        composer.dispose();
        async.elapse(pastDebounce);

        expect(tags.searched, ['r']);
      });
    });
  });
}
