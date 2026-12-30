// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';
import 'autocomplete_helpers.dart';

void main() {
  final sam = User(id: 'sam', name: 'Sam');

  test('suggestions use the configured triggers', () {
    fakeAsync((async) {
      final tags = TagTrigger();
      final composer = suggestionsComposer(triggers: [tags]);

      typeText(composer, '#ro');
      async.flushMicrotasks();

      expect(composer.suggestions.value?.trigger, same(tags));
    });
  });

  test('changing the supplied trigger list does not change the configured triggers', () {
    fakeAsync((async) {
      final tags = TagTrigger();
      final triggers = <StreamAutocompleteTrigger>[tags];
      final composer = suggestionsComposer(triggers: triggers);

      triggers.clear();
      typeText(composer, '#ro');
      async.flushMicrotasks();

      expect(composer.suggestions.value?.trigger, same(tags));
    });
  });

  test('an unchanged query does not notify while its search is pending', () {
    fakeAsync((async) {
      final tags = TagTrigger()..gates['ro'] = Completer<void>();
      final composer = suggestionsComposer(triggers: [tags]);
      typeText(composer, '#ro');
      final before = composer.suggestions.value;
      var notified = 0;
      composer.suggestions.addListener(() => notified++);

      typeText(composer, '#ro and more', cursor: 3);
      async.elapse(pastDebounce);

      expect(notified, 0);
      expect(composer.suggestions.value, same(before));
    });
  });

  test('an unchanged query does not notify after its search completes', () {
    fakeAsync((async) {
      final tags = TagTrigger();
      final composer = suggestionsComposer(triggers: [tags]);
      typeText(composer, '#ro');
      async.flushMicrotasks();
      final before = composer.suggestions.value;
      var notified = 0;
      composer.suggestions.addListener(() => notified++);

      typeText(composer, '#ro and more', cursor: 3);
      async.elapse(pastDebounce);

      expect(notified, 0);
      expect(composer.suggestions.value, same(before));
    });
  });

  test('an unchanged query is not searched again while its search is pending', () {
    fakeAsync((async) {
      final tags = TagTrigger()..gates['ro'] = Completer<void>();
      final composer = suggestionsComposer(triggers: [tags]);
      typeText(composer, '#ro');

      typeText(composer, '#ro and more', cursor: 3);
      async.elapse(pastDebounce);

      expect(tags.searched, ['ro']);
    });
  });

  test('an unchanged query is not searched again after its search completes', () {
    fakeAsync((async) {
      final tags = TagTrigger();
      final composer = suggestionsComposer(triggers: [tags]);
      typeText(composer, '#ro');
      async.flushMicrotasks();

      typeText(composer, '#ro and more', cursor: 3);
      async.elapse(pastDebounce);

      expect(tags.searched, ['ro']);
    });
  });

  group('a match', () {
    test('opens the suggestions at once, searching', () {
      fakeAsync((async) {
        final composer = suggestionsComposer(triggers: [TagTrigger()]);

        typeText(composer, '#ro');

        final suggestions = composer.suggestions.value;
        expect(suggestions?.query.text, 'ro');
        expect(suggestions?.options, isEmpty);
        expect(suggestions?.isLoading, isTrue);
      });
    });

    test('is searched at once', () {
      fakeAsync((async) {
        final tags = TagTrigger();
        final composer = suggestionsComposer(triggers: [tags]);

        typeText(composer, '#ro');

        expect(tags.searched, ['ro']);
      });
    });

    test('is searched with the message as just typed', () {
      fakeAsync((async) {
        final tags = TagTrigger();
        final composer = suggestionsComposer(triggers: [tags]);

        typeText(composer, 'go #ro');

        expect(tags.typed.single, 'go #ro');
      });
    });

    test('offers the options found', () {
      fakeAsync((async) {
        final composer = suggestionsComposer(triggers: [TagTrigger()]);

        typeText(composer, '#ro');
        async.flushMicrotasks();

        final suggestions = composer.suggestions.value;
        expect(suggestions?.options, ['rocket']);
        expect(suggestions?.isLoading, isFalse);
      });
    });

    test("of a custom trigger is typed by the trigger's options", () {
      fakeAsync((async) {
        final composer = suggestionsComposer(triggers: [TagTrigger()]);

        typeText(composer, '#ro');

        expect(composer.suggestions.value, isA<StreamAutocompleteValue<String>>());
      });
    });

    test('of a mention offers the members found', () {
      fakeAsync((async) {
        final composer = suggestionsComposer(
          channel: FakeChannel(members: [Member(user: sam)]),
        );

        typeText(composer, '@sa');
        async.flushMicrotasks();

        final suggestions = composer.suggestions.value;
        expect(suggestions, isA<StreamAutocompleteValue<StreamMention>>());
        expect(suggestions?.options, contains(StreamUserMention(user: sam)));
      });
    });

    test('of a command at the start offers the commands', () {
      fakeAsync((async) {
        final giphy = Command(name: 'giphy');
        final composer = suggestionsComposer(channel: FakeChannel(commands: [giphy]));

        typeText(composer, '/gi');
        async.flushMicrotasks();

        expect(composer.suggestions.value?.options, [StreamCommandOption(giphy)]);
      });
    });
  });

  group('a switch to another trigger', () {
    test("cancels the previous trigger's trailing search", () {
      fakeAsync((async) {
        final tags = TagTrigger();
        final plus = TagTrigger(character: '+');
        final composer = suggestionsComposer(triggers: [tags, plus]);
        typeText(composer, '#r');
        typeText(composer, '#ro');

        typeText(composer, '+f');
        async.elapse(pastDebounce);

        expect(tags.searched, ['r']);
        expect(plus.searched, ['f']);
        expect(composer.suggestions.value?.options, ['flutter']);
      });
    });

    test('searches the new one at once', () {
      fakeAsync((async) {
        final plus = TagTrigger(character: '+');
        final composer = suggestionsComposer(triggers: [TagTrigger(), plus]);
        typeText(composer, '#r');
        async.flushMicrotasks();

        typeText(composer, '#r +r');

        expect(plus.searched, ['r']);
      });
    });

    test("drops the last trigger's options", () {
      fakeAsync((async) {
        final composer = suggestionsComposer(
          triggers: [
            TagTrigger(),
            TagTrigger(character: '+'),
          ],
        );
        typeText(composer, '#r');
        async.flushMicrotasks();

        typeText(composer, '#r +r');

        expect(composer.suggestions.value?.options, isEmpty);
      });
    });
  });

  test('a command typed at the start opens the commands, even with a mention in it', () {
    final composer = suggestionsComposer();

    typeText(composer, '/foo@ba');

    expect(composer.suggestions.value?.trigger, isA<StreamCommandTrigger>());
  });

  test('a mention typed after a command opens the mentions', () {
    final composer = suggestionsComposer();

    typeText(composer, '/giphy @ba');

    expect(composer.suggestions.value?.trigger, isA<StreamMentionTrigger>());
  });

  test('a command typed after other text opens nothing', () {
    final composer = suggestionsComposer(
      channel: FakeChannel(commands: [Command(name: 'giphy')]),
    );

    typeText(composer, 'hi /gi');

    expect(composer.suggestions.value, isNull);
  });

  test('a space after the query closes the suggestions', () {
    fakeAsync((async) {
      final composer = suggestionsComposer(triggers: [TagTrigger()]);
      typeText(composer, '#ro');

      typeText(composer, '#ro ');

      expect(composer.suggestions.value, isNull);
    });
  });

  test('text set without a cursor opens nothing', () {
    final composer = suggestionsComposer(triggers: [TagTrigger()]);

    composer.text = '#ro';

    expect(composer.suggestions.value, isNull);
  });

  test('a trigger sharing its character with an earlier one is used when that one does not match', () {
    fakeAsync((async) {
      final tags = TagTrigger(character: '/');
      final composer = suggestionsComposer(triggers: [const StreamCommandTrigger(), tags]);

      typeText(composer, 'see /ro');
      async.flushMicrotasks();

      expect(composer.suggestions.value?.trigger, same(tags));
    });
  });

  test('the first matching trigger in the list wins', () {
    fakeAsync((async) {
      final tags = TagTrigger();
      final composer = suggestionsComposer(
        triggers: [
          tags,
          TagTrigger(character: '#r'),
        ],
      );

      typeText(composer, '#ro');

      expect(composer.suggestions.value?.trigger, same(tags));
    });
  });

  test('an empty trigger list opens nothing', () {
    final composer = suggestionsComposer(triggers: []);

    typeText(composer, '@sa');

    expect(composer.suggestions.value, isNull);
  });
}
