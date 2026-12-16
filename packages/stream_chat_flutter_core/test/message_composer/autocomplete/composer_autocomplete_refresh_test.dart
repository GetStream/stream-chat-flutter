// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';

void main() {
  final sam = User(id: 'sam', name: 'Sam');

  group('when the search failed', () {
    test('a refresh searches the failed query again', () {
      fakeAsync((async) {
        final tags = _TagTrigger()..error = StateError('offline');
        final composer = _composer(triggers: [tags]);
        _type(composer, '#ro');
        async.flushMicrotasks();

        composer.refreshSuggestions();

        expect(tags.searched, ['ro', 'ro']);
      });
    });

    test('a refresh clears the error while it runs', () {
      fakeAsync((async) {
        final tags = _TagTrigger()..error = StateError('offline');
        final composer = _composer(triggers: [tags]);
        _type(composer, '#ro');
        async.flushMicrotasks();

        composer.refreshSuggestions();

        final suggestions = composer.suggestions.value!;
        expect(suggestions.isLoading, isTrue);
        expect(suggestions.error, isNull);
      });
    });

    test('a refresh that succeeds offers its options', () {
      fakeAsync((async) {
        final tags = _TagTrigger()..error = StateError('offline');
        final composer = _composer(triggers: [tags]);
        _type(composer, '#ro');
        async.flushMicrotasks();

        tags.error = null;
        composer.refreshSuggestions();
        async.flushMicrotasks();

        final suggestions = composer.suggestions.value!;
        expect(suggestions.options, ['rocket']);
        expect(suggestions.isLoading, isFalse);
        expect(suggestions.error, isNull);
      });
    });

    test('a refresh that finds nothing leaves the suggestions open', () {
      fakeAsync((async) {
        final trigger = _ControlledTrigger();
        final composer = _composer(triggers: [trigger]);
        _type(composer, '#r');
        trigger.requests.single.completeError(StateError('offline'));
        async.flushMicrotasks();

        composer.refreshSuggestions();
        trigger.requests.last.complete([]);
        async.flushMicrotasks();

        final suggestions = composer.suggestions.value;
        expect(suggestions?.hasOptions, isFalse);
        expect(suggestions?.isLoading, isFalse);
        expect(suggestions?.error, isNull);
      });
    });

    test('a refresh offers channel members once their lookup works', () {
      fakeAsync((async) {
        final channel = FakeChannel(
          members: [Member(user: sam)],
          memberCount: 500,
        )..memberQueryError = StateError('offline');
        final composer = _composer(
          channel: channel,
          triggers: [const StreamMentionTrigger()],
        );
        _type(composer, '@sa');
        async.flushMicrotasks();

        channel.memberQueryError = null;
        composer.refreshSuggestions();
        async.flushMicrotasks();

        final suggestions = composer.suggestions.value!;
        expect(suggestions.options, [StreamUserMention(user: sam)]);
        expect(suggestions.error, isNull);
      });
    });

    test('a refresh offers app users once their lookup works', () {
      fakeAsync((async) {
        final client = FakeClient(users: [sam])..userQueryError = StateError('offline');
        final composer = _composer(
          channel: FakeChannel(client: client),
          triggers: [const StreamMentionTrigger(includeAllAppUsers: true)],
        );
        _type(composer, '@sa');
        async.flushMicrotasks();

        client.userQueryError = null;
        composer.refreshSuggestions();
        async.flushMicrotasks();

        final suggestions = composer.suggestions.value!;
        expect(suggestions.options, [StreamUserMention(user: sam)]);
        expect(suggestions.error, isNull);
      });
    });
  });

  group('when options are shown', () {
    test('a refresh keeps them while it searches', () {
      fakeAsync((async) {
        final composer = _composer(triggers: [_TagTrigger()]);
        _type(composer, '#r');
        async.flushMicrotasks();

        composer.refreshSuggestions();

        final suggestions = composer.suggestions.value!;
        expect(suggestions.options, ['rocket', 'ruby']);
        expect(suggestions.isLoading, isTrue);
      });
    });

    test('a refresh lets one be picked while it searches', () {
      fakeAsync((async) {
        final composer = _composer(triggers: [_TagTrigger()]);
        _type(composer, '#r');
        async.flushMicrotasks();

        composer.refreshSuggestions();
        composer.selectSuggestion('ruby');

        expect(composer.text, '#ruby ');
      });
    });

    test('a refresh that fails clears them', () {
      fakeAsync((async) {
        final trigger = _ControlledTrigger();
        final composer = _composer(triggers: [trigger]);
        _type(composer, '#r');
        trigger.requests.single.complete(['rocket']);
        async.flushMicrotasks();

        composer.refreshSuggestions();
        final error = StateError('offline');
        trigger.requests.last.completeError(error);
        async.flushMicrotasks();

        final suggestions = composer.suggestions.value!;
        expect(suggestions.options, isEmpty);
        expect(suggestions.isLoading, isFalse);
        expect(suggestions.error, same(error));
      });
    });
  });

  group('while a query waits for its debounce', () {
    test('a refresh searches it at once', () {
      fakeAsync((async) {
        final tags = _TagTrigger();
        final composer = _composer(triggers: [tags]);
        _type(composer, '#r');
        _type(composer, '#ro');

        composer.refreshSuggestions();

        expect(tags.searched, ['r', 'ro']);
      });
    });

    test('a refresh does not search it again once the debounce passes', () {
      fakeAsync((async) {
        final tags = _TagTrigger();
        final composer = _composer(triggers: [tags]);
        _type(composer, '#r');
        _type(composer, '#ro');

        composer.refreshSuggestions();
        async.elapse(_pastDebounce);

        expect(tags.searched, ['r', 'ro']);
        expect(composer.suggestions.value!.options, ['rocket']);
      });
    });

    test('a refresh leaves the next query typed to its debounce', () {
      fakeAsync((async) {
        final tags = _TagTrigger();
        final composer = _composer(triggers: [tags]);
        _type(composer, '#r');
        _type(composer, '#ro');
        composer.refreshSuggestions();
        async.elapse(_pastDebounce);

        _type(composer, '#roc');
        async.elapse(_pastDebounce);

        expect(tags.searched, ['r', 'ro', 'roc']);
        expect(composer.suggestions.value!.isLoading, isFalse);
      });
    });
  });

  test('a refresh ignores a late result from an earlier search of the same query', () {
    fakeAsync((async) {
      final trigger = _ControlledTrigger();
      final composer = _composer(triggers: [trigger]);
      _type(composer, '#r');
      composer.refreshSuggestions();
      trigger.requests.last.complete(['refreshed']);
      async.flushMicrotasks();

      trigger.requests.first.complete(['old result']);
      async.flushMicrotasks();

      expect(composer.suggestions.value?.options, ['refreshed']);
    });
  });

  test('a refresh ignores a late failure from an earlier search of the same query', () {
    fakeAsync((async) {
      final trigger = _ControlledTrigger();
      final composer = _composer(triggers: [trigger]);
      _type(composer, '#r');
      composer.refreshSuggestions();
      trigger.requests.last.complete(['refreshed']);
      async.flushMicrotasks();

      trigger.requests.first.completeError(StateError('old failure'));
      async.flushMicrotasks();

      final suggestions = composer.suggestions.value!;
      expect(suggestions.options, ['refreshed']);
      expect(suggestions.error, isNull);
    });
  });

  test('a refresh does nothing before a query is typed', () {
    fakeAsync((async) {
      final tags = _TagTrigger();
      final composer = _composer(triggers: [tags]);

      composer.refreshSuggestions();

      expect(tags.searched, isEmpty);
      expect(composer.suggestions.value, isNull);
    });
  });

  test('a refresh does nothing after the suggestions are dismissed', () {
    fakeAsync((async) {
      final tags = _TagTrigger();
      final composer = _composer(triggers: [tags]);
      _type(composer, '#r');
      composer.dismissSuggestions();

      composer.refreshSuggestions();
      async.elapse(_pastDebounce);

      expect(tags.searched, ['r']);
      expect(composer.suggestions.value, isNull);
    });
  });

  test('a refresh searches nothing when a listener dismisses the suggestions as it starts', () {
    fakeAsync((async) {
      final tags = _TagTrigger();
      final composer = _composer(triggers: [tags]);
      _type(composer, '#r');
      async.flushMicrotasks();
      composer.suggestions.addListener(() {
        if (composer.suggestions.value?.isLoading ?? false) composer.dismissSuggestions();
      });

      composer.refreshSuggestions();
      async.elapse(_pastDebounce);

      expect(tags.searched, ['r']);
      expect(composer.suggestions.value, isNull);
    });
  });

  test('a refresh does nothing after the composer is disposed', () {
    fakeAsync((async) {
      final tags = _TagTrigger();
      final composer = _composer(triggers: [tags], dispose: false);
      _type(composer, '#r');
      async.flushMicrotasks();
      final before = composer.suggestions.value;
      composer.dispose();

      composer.refreshSuggestions();
      async.elapse(_pastDebounce);

      expect(tags.searched, ['r']);
      expect(composer.suggestions.value, same(before));
    });
  });
}

// Past the default debounce of 300 milliseconds.
const _pastDebounce = Duration(milliseconds: 301);

StreamMessageComposerController _composer({
  FakeChannel? channel,
  required List<StreamAutocompleteTrigger> triggers,
  bool dispose = true,
}) {
  final composer = StreamMessageComposerController(
    channel: channel ?? FakeChannel(),
    config: StreamMessageComposerConfig(draftsEnabled: false, autocompleteTriggers: triggers),
  );
  if (dispose) addTearDown(composer.dispose);
  return composer;
}

// Types [text], with the cursor at the end.
void _type(StreamMessageComposerController composer, String text) {
  composer.textEditingValue = TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: text.length),
  );
}

// Suggests tags after `#`, and throws [error] when it is set.
final class _TagTrigger extends StreamAutocompleteTrigger<String> {
  _TagTrigger() : super(character: '#');

  static const _tags = ['rocket', 'ruby', 'flutter'];

  final searched = <String>[];
  Error? error;

  @override
  Future<List<String>> search(StreamAutocompleteQuery query, StreamMessageComposerController controller) async {
    searched.add(query.text);
    if (error case final error?) throw error;
    return [
      for (final tag in _tags)
        if (tag.startsWith(query.text)) tag,
    ];
  }

  @override
  void select(String option, StreamMessageComposerController controller) {
    controller.acceptSuggestion(option);
  }
}

// Suggests after `#` whatever each search's request completes with.
final class _ControlledTrigger extends StreamAutocompleteTrigger<String> {
  _ControlledTrigger() : super(character: '#');

  final requests = <Completer<List<String>>>[];

  @override
  Future<List<String>> search(StreamAutocompleteQuery query, StreamMessageComposerController controller) {
    final request = Completer<List<String>>();
    requests.add(request);
    return request.future;
  }

  @override
  void select(String option, StreamMessageComposerController controller) {
    controller.acceptSuggestion(option);
  }
}
