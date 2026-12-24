// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';

import 'autocomplete_helpers.dart';

void main() {
  group('when a listener reacts to a publication', () {
    test('refreshing an opening query starts only the refreshed search', () {
      fakeAsync((async) {
        final trigger = ControlledTrigger();
        final composer = suggestionsComposer(triggers: [trigger]);
        var refreshed = false;
        composer.suggestions.addListener(() {
          if (refreshed || composer.suggestions.value == null) return;
          refreshed = true;
          composer.refreshSuggestions();
        });

        typeText(composer, '#r');
        async.elapse(pastDebounce);

        expect(refreshed, isTrue);
        expect(trigger.requests, hasLength(1));
        trigger.requests.single.complete(['refreshed']);
        async.flushMicrotasks();
        expect(composer.suggestions.value?.options, ['refreshed']);
      });
    });

    test('refreshing a changed query cancels its pending debounce', () {
      fakeAsync((async) {
        final trigger = ControlledTrigger();
        final composer = suggestionsComposer(triggers: [trigger]);
        typeText(composer, '#r');
        trigger.requests.single.complete(['old result']);
        async.flushMicrotasks();
        var refreshed = false;
        composer.suggestions.addListener(() {
          if (refreshed || composer.suggestions.value?.query.text != 'ro') return;
          refreshed = true;
          composer.refreshSuggestions();
        });

        typeText(composer, '#ro');

        expect(trigger.requests, hasLength(2));
        trigger.requests.last.complete(['refreshed']);
        async.elapse(pastDebounce);
        expect(trigger.requests, hasLength(2));
        expect(composer.suggestions.value?.options, ['refreshed']);
      });
    });

    test('dismissing an opening query starts no search', () {
      fakeAsync((async) {
        final trigger = ControlledTrigger();
        final composer = suggestionsComposer(triggers: [trigger]);
        composer.suggestions.addListener(() {
          if (composer.suggestions.value != null) composer.dismissSuggestions();
        });

        typeText(composer, '#r');
        async.elapse(pastDebounce);

        expect(trigger.requests, isEmpty);
        expect(composer.suggestions.value, isNull);
      });
    });

    test('refreshing a completed search keeps the refreshed loading state', () {
      fakeAsync((async) {
        final trigger = ControlledTrigger();
        final composer = suggestionsComposer(triggers: [trigger]);
        var refreshed = false;
        composer.suggestions.addListener(() {
          final suggestions = composer.suggestions.value;
          if (refreshed || suggestions == null || suggestions.isLoading) return;
          refreshed = true;
          composer.refreshSuggestions();
        });
        typeText(composer, '#r');

        trigger.requests.single.complete(['first result']);
        async.flushMicrotasks();

        expect(trigger.requests, hasLength(2));
        expect(composer.suggestions.value?.isLoading, isTrue);
        expect(composer.suggestions.value?.options, ['first result']);
        trigger.requests.last.complete(['refreshed']);
        async.flushMicrotasks();
        expect(composer.suggestions.value?.isLoading, isFalse);
        expect(composer.suggestions.value?.options, ['refreshed']);
      });
    });

    test('disposal requested by a listener drops the pending result', () {
      fakeAsync((async) {
        final trigger = ControlledTrigger();
        final composer = suggestionsComposer(triggers: [trigger], dispose: false);
        var disposalScheduled = false;
        composer.suggestions.addListener(() {
          if (disposalScheduled) return;
          disposalScheduled = true;
          // ChangeNotifier must not be disposed inside notifyListeners.
          scheduleMicrotask(composer.dispose);
        });

        typeText(composer, '#r');
        final before = composer.suggestions.value;
        async.flushMicrotasks();
        expect(composer.disposed, isTrue);

        trigger.requests.single.complete(['too late']);
        async.elapse(pastDebounce);

        expect(trigger.requests, hasLength(1));
        expect(composer.suggestions.value, same(before));
      });
    });
  });
}
