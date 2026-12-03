// ignore_for_file: cascade_invocations

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../message_composer/fake_chat.dart';
import 'autocomplete_helpers.dart';

void main() {
  test('StreamCommandAutocompleteSource offers the channel commands that match the query', () async {
    final channel = FakeChannel(commands: [_giphy, _ban]);
    final composer = composerWith(channel, text: '/gi');

    final options = await _options(composer);

    expect(options, [CommandOption(_giphy)]);
  });

  test('StreamCommandAutocompleteSource carries why a command cannot be used', () async {
    final channel = FakeChannel(commands: [_giphy]);
    final composer = composerWith(channel)..edit(sentMessage(text: '/gi'));

    final options = await _options(composer);

    expect(options, [CommandOption(_giphy, blockedReason: CommandBlockedReason.editing)]);
  });

  test('StreamCommandAutocompleteSource offers nothing before the channel exists', () async {
    final composer = composerWith(FakeChannel(created: false, commands: [_giphy]), text: '/gi');

    final options = await _options(composer);

    expect(options, isEmpty);
  });
}

final _giphy = Command(name: 'giphy', set: CommandSet.fun);
final _ban = Command(name: 'ban', set: CommandSet.moderation);

const _commands = StreamCommandAutocompleteSource();

// The commands offered for what was typed after the last `/`.
Future<List<StreamMessageComposerAutocompleteOption>> _options(StreamMessageComposerController composer) {
  return searchAfter(composer, _commands, '/');
}
