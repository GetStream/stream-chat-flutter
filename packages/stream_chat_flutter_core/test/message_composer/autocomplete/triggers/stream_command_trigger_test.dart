// ignore_for_file: cascade_invocations

import 'package:fake_async/fake_async.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../../fake_chat.dart';

void main() {
  final giphy = Command(name: 'giphy');
  final ban = Command(name: 'ban', set: CommandSet.moderation);

  test('search finds the commands whose name contains the query', () async {
    final channel = FakeChannel(commands: [giphy, ban]);

    final options = await _search(_composer(channel), 'gi');

    expect(options, [StreamCommandOption(giphy)]);
  });

  test('search carries why a command cannot run', () async {
    final channel = FakeChannel(commands: [ban]);
    final quoting = _composer(channel)..quote(sentMessage(id: 'quoted'));

    final options = await _search(quoting, 'ba');

    expect(options, [StreamCommandOption(ban, blockedReason: CommandBlockedReason.quoting)]);
  });

  test('search offers the commands an edit cannot run while a message is edited', () async {
    final channel = FakeChannel(commands: [giphy]);
    final editing = _composer(channel)..edit(sentMessage(text: 'hi'));

    final options = await _search(editing, 'gi');

    expect(options, [StreamCommandOption(giphy, blockedReason: CommandBlockedReason.editing)]);
  });

  test('search finds nothing before the channel exists', () async {
    final channel = FakeChannel(created: false, commands: [giphy]);

    final options = await _search(_composer(channel), 'gi');

    expect(options, isEmpty);
  });

  test('the suggestions follow each typed character without waiting for a debounce', () {
    fakeAsync((async) {
      final go = Command(name: 'go');
      final composer = _composer(FakeChannel(commands: [giphy, go]));
      _type(composer, '/g');
      async.flushMicrotasks();
      // The next keystroke arrives on a later turn of the event loop.
      async.elapse(Duration.zero);

      _type(composer, '/gi');
      async.flushMicrotasks();

      expect(composer.suggestions.value?.options, [StreamCommandOption(giphy)]);
    });
  });

  test('a command typed while editing is offered as one an edit cannot run', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(commands: [giphy]))..edit(sentMessage(text: 'hi'));

      _type(composer, '/gi');
      async.flushMicrotasks();

      final options = composer.suggestions.value?.options;
      expect(options, [StreamCommandOption(giphy, blockedReason: CommandBlockedReason.editing)]);
    });
  });

  test('select makes the message run the command', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(commands: [giphy]));
      _type(composer, '/gi');
      async.flushMicrotasks();

      composer.selectSuggestion(StreamCommandOption(giphy));

      expect(composer.value.command, giphy);
    });
  });

  test('select closes the suggestions', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(commands: [giphy]));
      _type(composer, '/gi');
      async.flushMicrotasks();

      composer.selectSuggestion(StreamCommandOption(giphy));

      expect(composer.suggestions.value, isNull);
    });
  });

  test('select of a command that cannot run sets nothing', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(commands: [ban]))..quote(sentMessage(id: 'quoted'));
      _type(composer, '/ba');
      async.flushMicrotasks();

      composer.selectSuggestion(composer.suggestions.value!.options.single);

      expect(composer.value.command, isNull);
    });
  });

  test('select closes the suggestions for a command that cannot run', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(commands: [ban]))..quote(sentMessage(id: 'quoted'));
      _type(composer, '/ba');
      async.flushMicrotasks();

      composer.selectSuggestion(composer.suggestions.value!.options.single);

      expect(composer.suggestions.value, isNull);
    });
  });
}

// What the command trigger finds for [text] typed after `/` in [composer].
Future<List<StreamCommandOption>> _search(StreamMessageComposerController composer, String text) async {
  final query = StreamAutocompleteQuery(
    text: text,
    range: TextRange(start: 1, end: 1 + text.length),
  );
  return const StreamCommandTrigger().search(query, composer);
}

StreamMessageComposerController _composer(FakeChannel channel) {
  final composer = StreamMessageComposerController(
    channel: channel,
    config: const StreamMessageComposerConfig(draftsEnabled: false),
  );
  addTearDown(composer.dispose);
  return composer;
}

void _type(StreamMessageComposerController composer, String text) {
  composer.textEditingValue = TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: text.length),
  );
}
