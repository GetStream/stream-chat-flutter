// ignore_for_file: cascade_invocations

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

void main() {
  test('addMention records the mention', () {
    final mention = StreamUserMention(user: _jane);
    final composer = _composer(FakeChannel(), text: '@ja');

    _pick(composer, mention, const TextRange(start: 1, end: 3));

    expect(composer.value.mentions, [mention]);
  });

  test("addMention keeps an app's own mentions that differ, once each", () {
    final composer = _composer(FakeChannel());

    composer.addMention(const _TicketMention('T-1'));
    composer.addMention(const _TicketMention('T-2'));
    composer.addMention(const _TicketMention('T-1'));

    expect(composer.value.mentions, const [_TicketMention('T-1'), _TicketMention('T-2')]);
  });

  test('sendMessage sends a selected user mention', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hi @ja');
    _pick(composer, StreamUserMention(user: _jane), const TextRange(start: 4, end: 6));

    await composer.sendMessage();

    expect(channel.sent.single.message.mentionedUsers, [_jane]);
  });

  test('sendMessage drops a mention whose text was deleted', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hi @ja');
    _pick(composer, StreamUserMention(user: _jane), const TextRange(start: 4, end: 6));
    composer.textEditingController.text = 'hi';

    await composer.sendMessage();

    expect(channel.sent.single.message.mentionedUsers, isEmpty);
  });

  test('sendMessage drops a mention whose text only starts the same', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hi @Janet')..addMention(StreamUserMention(user: _jane));

    await composer.sendMessage();

    expect(channel.sent.single.message.mentionedUsers, isEmpty);
  });

  test('sendMessage sends @here and @channel', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: '@here and @channel')
      ..addMention(const StreamHereMention())
      ..addMention(const StreamChannelMention());

    await composer.sendMessage();

    final sent = channel.sent.single.message;
    expect(sent.mentionedHere, isTrue);
    expect(sent.mentionedChannel, isTrue);
  });

  test('removeMention stops the mention being sent although its text stays', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hi @Jane')..addMention(StreamUserMention(user: _jane));

    composer.removeMention(StreamUserMention(user: _jane));
    await composer.sendMessage();

    expect(channel.sent.single.message.mentionedUsers, isEmpty);
  });

  test('sendMessage sends a role mention by its name', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hi @admins')..addMention(const StreamRoleMention(role: 'admins'));

    await composer.sendMessage();

    expect(channel.sent.single.message.mentionedRoles, ['admins']);
  });

  test('sendMessage sends a group mention with its id', () async {
    final channel = FakeChannel();
    final team = UserGroup(id: 'team-1', name: 'team', createdAt: DateTime(2026), updatedAt: DateTime(2026));
    final composer = _composer(channel, text: 'hi @team')..addMention(StreamGroupMention(userGroup: team));

    await composer.sendMessage();

    expect(channel.sent.single.message.mentionedGroupIds, ['team-1']);
  });

  test('mentioning a user again whose details changed keeps one mention', () {
    final composer = _composer(FakeChannel(), text: '@Bob hi');

    composer.addMention(
      StreamUserMention(
        user: User(id: 'bob', name: 'Bob'),
      ),
    );
    composer.addMention(
      StreamUserMention(
        user: User(id: 'bob', name: 'Bob', online: true),
      ),
    );

    expect(composer.value.toMessage().mentionedUsers.map((it) => it.id), ['bob']);
  });

  test('removeMention drops a user mention whose details changed since', () {
    final composer = _composer(FakeChannel(), text: '@Bob hi');
    composer.addMention(
      StreamUserMention(
        user: User(id: 'bob', name: 'Bob'),
      ),
    );

    composer.removeMention(
      StreamUserMention(
        user: User(id: 'bob', name: 'Bob', online: true),
      ),
    );

    expect(composer.value.mentions, isEmpty);
  });
}

final _jane = User(id: 'jane', name: 'Jane');

StreamMessageComposerController _composer(
  FakeChannel channel, {
  String? text,
}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    value: MessageComposerValue(text: text ?? ''),
  );
  addTearDown(composer.dispose);
  return composer;
}

// Writes [mention] over [range] and records it, as picking one does.
void _pick(StreamMessageComposerController composer, StreamMention mention, TextRange range) {
  final field = composer.textEditingController;
  field.text = field.text.replaceRange(range.start, range.end, '${mention.display} ');
  composer.addMention(mention);
}

// An app's own kind of mention, equal by its ticket.
final class _TicketMention extends StreamMention {
  const _TicketMention(this.ticket);

  final String ticket;

  @override
  String get display => ticket;

  @override
  bool operator ==(Object other) => other is _TicketMention && other.ticket == ticket;

  @override
  int get hashCode => ticket.hashCode;
}
