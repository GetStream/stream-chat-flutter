// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'autocomplete_helpers.dart';

void main() {
  group('a search that returns synchronously', () {
    test('is given the query the suggestions hold', () {
      fakeAsync((async) {
        final trigger = _SyncTrigger();
        final composer = suggestionsComposer(triggers: [trigger]);

        typeText(composer, 'go #ro');

        final query = composer.suggestions.value!.query;
        expect(trigger.query, same(query));
        expect(query.text, 'ro');
        expect(query.range, const TextRange(start: 4, end: 6));
      });
    });

    test('is given the composer', () {
      fakeAsync((async) {
        final trigger = _SyncTrigger();
        final composer = suggestionsComposer(triggers: [trigger]);

        typeText(composer, 'go #ro');

        expect(trigger.controller, same(composer));
      });
    });

    test('offers the options found', () {
      fakeAsync((async) {
        final composer = suggestionsComposer(triggers: [_SyncTrigger()]);
        typeText(composer, 'go #ro');

        async.flushMicrotasks();

        final suggestions = composer.suggestions.value!;
        expect(suggestions.query.text, 'ro');
        expect(suggestions.options, ['rocket']);
        expect(suggestions.isLoading, isFalse);
      });
    });

    test('reports thrown errors without closing the query', () {
      fakeAsync((async) {
        final error = StateError('search failed');
        final composer = suggestionsComposer(triggers: [_SyncTrigger(error: error)]);

        typeText(composer, '#ro');
        async.flushMicrotasks();

        final value = composer.suggestions.value!;
        expect(value.query.text, 'ro');
        expect(value.options, isEmpty);
        expect(value.isLoading, isFalse);
        expect(value.error, same(error));
      });
    });

    test('publishes an immutable snapshot of the returned options', () {
      fakeAsync((async) {
        final trigger = _SyncTrigger();
        final composer = suggestionsComposer(triggers: [trigger]);
        typeText(composer, '#ro');
        async.flushMicrotasks();
        final options = composer.suggestions.value!.options;

        trigger.options.add('ruby');

        expect(options, ['rocket']);
        expect(() => options.add('ruby'), throwsUnsupportedError);
      });
    });
  });

  test('a search that finds nothing leaves the suggestions open with no options', () {
    fakeAsync((async) {
      final composer = suggestionsComposer(triggers: [TagTrigger()]);

      typeText(composer, '#zz');
      async.flushMicrotasks();

      expect(composer.suggestions.value?.hasOptions, isFalse);
    });
  });

  test('a search that finds nothing stops loading', () {
    fakeAsync((async) {
      final composer = suggestionsComposer(triggers: [TagTrigger()]);

      typeText(composer, '#zz');
      async.flushMicrotasks();

      expect(composer.suggestions.value?.isLoading, isFalse);
    });
  });

  test('a search that throws leaves the suggestions open with its error', () {
    fakeAsync((async) {
      final error = StateError('offline');
      final composer = suggestionsComposer(triggers: [TagTrigger()..error = error]);

      typeText(composer, '#ro');
      async.flushMicrotasks();

      expect(composer.suggestions.value?.error, error);
    });
  });

  test('a search that throws offers no options', () {
    fakeAsync((async) {
      final composer = suggestionsComposer(triggers: [TagTrigger()..error = StateError('offline')]);

      typeText(composer, '#ro');
      async.flushMicrotasks();

      expect(composer.suggestions.value?.options, isEmpty);
    });
  });

  test('a search that throws stops loading', () {
    fakeAsync((async) {
      final composer = suggestionsComposer(triggers: [TagTrigger()..error = StateError('offline')]);

      typeText(composer, '#ro');
      async.flushMicrotasks();

      expect(composer.suggestions.value?.isLoading, isFalse);
    });
  });

  test('a search that throws keeps the suggestions typed', () {
    fakeAsync((async) {
      final composer = suggestionsComposer(triggers: [TagTrigger()..error = StateError('offline')]);

      typeText(composer, '#ro');
      async.flushMicrotasks();

      expect(composer.suggestions.value, isA<StreamAutocompleteValue<String>>());
    });
  });

  group('a later query of the same trigger', () {
    test('a single query does not also run on the trailing edge', () {
      fakeAsync((async) {
        final tags = TagTrigger();
        final composer = suggestionsComposer(triggers: [tags]);

        typeText(composer, '#r');
        async.elapse(pastDebounce);

        expect(tags.searched, ['r']);
        expect(composer.suggestions.value?.isLoading, isFalse);
      });
    });

    test('searches only the latest query after typing settles', () {
      fakeAsync((async) {
        final tags = TagTrigger();
        final composer = suggestionsComposer(triggers: [tags]);
        typeText(composer, '#r');
        async.elapse(const Duration(milliseconds: 100));
        typeText(composer, '#ro');
        async.elapse(const Duration(milliseconds: 100));
        typeText(composer, '#roc');

        async.elapse(_justBeforeDebounce);
        async.elapse(const Duration(milliseconds: 1));

        expect(tags.searched, ['r', 'roc']);
      });
    });

    test('searches immediately again after an idle pause', () {
      fakeAsync((async) {
        final tags = TagTrigger();
        final composer = suggestionsComposer(triggers: [tags]);
        typeText(composer, '#r');
        async.elapse(pastDebounce);

        typeText(composer, '#ro');

        expect(tags.searched, ['r', 'ro']);
        async.elapse(pastDebounce);
        expect(tags.searched, ['r', 'ro']);
      });
    });

    test('drops an older result while the new query is still debouncing', () {
      fakeAsync((async) {
        final tags = TagTrigger()..gates['r'] = Completer<void>();
        final composer = suggestionsComposer(triggers: [tags]);
        typeText(composer, '#r');
        typeText(composer, '#ro');

        tags.gates['r']!.complete();
        async.flushMicrotasks();

        expect(tags.searched, ['r']);
        expect(composer.suggestions.value?.options, isEmpty);
        expect(composer.suggestions.value?.isLoading, isTrue);
      });
    });

    test('is not searched before its debounce passes', () {
      fakeAsync((async) {
        final tags = TagTrigger();
        final composer = suggestionsComposer(triggers: [tags]);
        typeText(composer, '#r');

        typeText(composer, '#ro');
        async.elapse(_justBeforeDebounce);

        expect(tags.searched, ['r']);
      });
    });

    test('is searched once its debounce passes', () {
      fakeAsync((async) {
        final tags = TagTrigger();
        final composer = suggestionsComposer(triggers: [tags]);
        typeText(composer, '#r');

        typeText(composer, '#ro');
        async.elapse(pastDebounce);

        expect(tags.searched, ['r', 'ro']);
      });
    });

    test("waits for the trigger's own debounce", () {
      fakeAsync((async) {
        final tags = TagTrigger(debounce: const Duration(seconds: 1));
        final composer = suggestionsComposer(triggers: [tags]);
        typeText(composer, '#r');

        typeText(composer, '#ro');
        async.elapse(pastDebounce);

        expect(tags.searched, ['r']);
      });
    });

    test('keeps the last options while it is searched', () {
      fakeAsync((async) {
        final composer = suggestionsComposer(triggers: [TagTrigger()]);
        typeText(composer, '#r');
        async.flushMicrotasks();

        typeText(composer, '#ro');

        final suggestions = composer.suggestions.value;
        expect(suggestions?.options, ['rocket', 'ruby']);
        expect(suggestions?.isLoading, isTrue);
      });
    });
  });

  test('a query closed before its debounce passes is not searched', () {
    fakeAsync((async) {
      final tags = TagTrigger();
      final composer = suggestionsComposer(triggers: [tags]);
      typeText(composer, '#r');
      typeText(composer, '#ro');

      typeText(composer, 'go');
      async.elapse(pastDebounce);

      expect(tags.searched, ['r']);
    });
  });

  test('a result for a query typed over is dropped', () {
    fakeAsync((async) {
      final tags = TagTrigger()..gates['r'] = Completer<void>();
      final composer = suggestionsComposer(triggers: [tags]);
      typeText(composer, '#r');
      typeText(composer, '#ro');
      async.elapse(pastDebounce);

      tags.gates['r']!.complete();
      async.flushMicrotasks();

      expect(composer.suggestions.value?.options, ['rocket']);
    });
  });

  test('a closed session cannot replace a reopened trigger with a late result', () {
    fakeAsync((async) {
      final trigger = ControlledTrigger();
      final composer = suggestionsComposer(triggers: [trigger]);
      typeText(composer, '#r');
      composer.dismissSuggestions();
      typeText(composer, '');
      typeText(composer, '#r');
      trigger.requests.last.complete(['new session']);
      async.flushMicrotasks();

      trigger.requests.first.complete(['old session']);
      async.flushMicrotasks();

      expect(composer.suggestions.value?.options, ['new session']);
    });
  });

  test('a closed session cannot replace a reopened trigger with a late failure', () {
    fakeAsync((async) {
      final trigger = ControlledTrigger();
      final composer = suggestionsComposer(triggers: [trigger]);
      typeText(composer, '#r');
      composer.dismissSuggestions();
      typeText(composer, '');
      typeText(composer, '#r');
      trigger.requests.last.complete(['new session']);
      async.flushMicrotasks();

      trigger.requests.first.completeError(StateError('closed session'));
      async.flushMicrotasks();

      final suggestions = composer.suggestions.value!;
      expect(suggestions.options, ['new session']);
      expect(suggestions.error, isNull);
    });
  });

  test('a query a listener types over as it opens is searched as typed', () {
    fakeAsync((async) {
      final tags = TagTrigger();
      final composer = suggestionsComposer(triggers: [tags]);
      typeText(composer, '#r');
      async.flushMicrotasks();
      composer.suggestions.addListener(() {
        if (composer.suggestions.value?.query.text == 'ro') typeText(composer, '#ru');
      });

      typeText(composer, '#ro');
      async.elapse(pastDebounce);

      expect(tags.searched, ['r', 'ru']);
      expect(composer.suggestions.value?.options, ['ruby']);
    });
  });

  test('typing a new query clears the previous error before its search runs', () {
    fakeAsync((async) {
      final trigger = ControlledTrigger();
      final composer = suggestionsComposer(triggers: [trigger]);
      typeText(composer, '#r');
      trigger.requests.single.completeError(StateError('offline'));
      async.flushMicrotasks();

      typeText(composer, '#ro');

      expect(trigger.requests, hasLength(1));
      expect(composer.suggestions.value!.isLoading, isTrue);
      expect(composer.suggestions.value!.error, isNull);
    });
  });

  test('an old query failure cannot replace a newer query success', () {
    fakeAsync((async) {
      final trigger = ControlledTrigger();
      final composer = suggestionsComposer(triggers: [trigger]);
      typeText(composer, '#r');
      typeText(composer, '#ro');
      async.elapse(pastDebounce);
      trigger.requests.last.complete(['rocket']);
      async.flushMicrotasks();

      trigger.requests.first.completeError(StateError('old failure'));
      async.flushMicrotasks();

      expect(composer.suggestions.value!.query.text, 'ro');
      expect(composer.suggestions.value!.options, ['rocket']);
      expect(composer.suggestions.value!.error, isNull);
    });
  });
}

// Just before the default debounce passes.
const _justBeforeDebounce = Duration(milliseconds: debounceMs - 1);

// Suggests `rocket` after `#` without waiting, or throws [error].
final class _SyncTrigger extends StreamAutocompleteTrigger<String> {
  _SyncTrigger({this.error}) : super(character: '#');

  final Error? error;
  final options = ['rocket'];
  StreamAutocompleteQuery? query;
  StreamMessageComposerController? controller;

  @override
  List<String> search(StreamAutocompleteQuery query, StreamMessageComposerController controller) {
    this.query = query;
    this.controller = controller;
    if (error case final error?) throw error;
    return options;
  }

  @override
  void select(String option, StreamMessageComposerController controller) {
    controller.acceptSuggestion(option);
  }
}
