// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'autocomplete_helpers.dart';

void main() {
  group('when the suggestions are dismissed', () {
    test('closes the suggestions', () {
      fakeAsync((async) {
        final composer = suggestionsComposer(triggers: [TagTrigger()]);
        typeText(composer, '#ro');

        composer.dismissSuggestions();

        expect(composer.suggestions.value, isNull);
      });
    });

    test('holds when a listener dismisses them as the text changes', () {
      final composer = suggestionsComposer(triggers: [TagTrigger()]);
      var once = true;
      composer.addListener(() {
        if (once && composer.value.text == '#ro') {
          once = false;
          composer.dismissSuggestions();
        }
      });

      typeText(composer, '#ro');

      expect(composer.suggestions.value, isNull);
    });

    test('holds while only the cursor moves', () {
      fakeAsync((async) {
        final composer = suggestionsComposer(triggers: [TagTrigger()]);
        typeText(composer, 'hi #ro');
        composer.dismissSuggestions();

        composer.selection = const TextSelection.collapsed(offset: 5);

        expect(composer.suggestions.value, isNull);
      });
    });

    test('ends once the text changes', () {
      fakeAsync((async) {
        final composer = suggestionsComposer(triggers: [TagTrigger()]);
        typeText(composer, '#r');
        composer.dismissSuggestions();

        typeText(composer, '#ro');

        expect(composer.suggestions.value?.query.text, 'ro');
      });
    });

    test('ends once the text changes, even back to what it was', () {
      fakeAsync((async) {
        final composer = suggestionsComposer(triggers: [TagTrigger()]);
        typeText(composer, '#ro');
        composer.dismissSuggestions();

        typeText(composer, '#ro ');
        typeText(composer, '#ro');

        expect(composer.suggestions.value?.query.text, 'ro');
      });
    });

    test('drops the result of a search under way', () {
      fakeAsync((async) {
        final tags = TagTrigger()..gates['ro'] = Completer<void>();
        final composer = suggestionsComposer(triggers: [tags]);
        typeText(composer, '#ro');

        composer.dismissSuggestions();
        tags.gates['ro']!.complete();
        async.flushMicrotasks();

        expect(composer.suggestions.value, isNull);
      });
    });
  });
}
