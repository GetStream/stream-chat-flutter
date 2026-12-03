// ignore_for_file: cascade_invocations

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

void main() {
  test('starting an edit clears the quote and command, and cancelling it puts back the quote and what was written', () {
    final composer = _composer(FakeChannel())
      ..text = 'hi'
      ..quote(sentMessage(id: 'quoted'))
      ..setCommand(_giphy)
      ..edit(sentMessage(text: 'typo'));
    final duringEdit = (composer.value.quotedMessage, composer.value.command);

    composer.cancelEdit();

    expect(duringEdit, (null, null));
    expect((composer.value.text, composer.value.quotedMessage?.id, composer.value.command), ('hi', 'quoted', null));
  });

  test("a command can't be set while editing", () {
    final composer = _composer(FakeChannel())..edit(sentMessage(text: 'typo'));

    expect(composer.setCommand(_giphy), CommandBlockedReason.editing);
    expect((composer.value.command, composer.value.text), (null, 'typo'));
  });

  test('setCommand returns why the command cannot be set, and sets nothing', () {
    final composer = _composer(FakeChannel())..edit(sentMessage());

    final reason = composer.setCommand(_giphy);

    expect((reason, composer.value.command), (CommandBlockedReason.editing, null));
  });

  test('setCommand returns null once the command is set', () {
    final composer = _composer(FakeChannel());

    expect(composer.setCommand(_giphy), isNull);
    expect(composer.value.command, _giphy);
  });

  test('validateCommand says no command can be set while editing', () {
    final composer = _composer(FakeChannel());
    final before = composer.validateCommand(_giphy);

    composer.edit(sentMessage());

    expect((before, composer.validateCommand(_giphy)), (null, CommandBlockedReason.editing));
  });

  test('clearCommand puts back the mentions set aside for the command', () {
    final jane = User(id: 'jane', name: 'Jane');
    final composer = _composer(FakeChannel(), text: '@Jane ')..addMention(StreamUserMention(user: jane));

    composer.setCommand(_giphy);
    composer.clearCommand();

    expect(composer.value.mentions, [StreamUserMention(user: jane)]);
  });

  test('a command keeps sending a thread reply to the channel too', () {
    final composer = _composer(FakeChannel(), value: const MessageComposerValue(alsoSendToChannel: true));

    composer.setCommand(_giphy);
    final duringCommand = composer.value.alsoSendToChannel;
    composer.alsoSendToChannel = false;
    composer.clearCommand();

    expect((duringCommand, composer.value.alsoSendToChannel), (true, false));
  });

  test('quote during an edit with a moderation command notifies its listeners once', () {
    final composer = _composer(FakeChannel())..edit(sentMessage(text: 'original'));
    var notified = 0;
    composer.addListener(() => notified += 1);

    composer.quote(sentMessage(id: 'quoted'));

    expect(notified, 1);
  });

  test('setCommand does nothing for a command validateCommand rejects', () {
    final composer = _composer(FakeChannel())..edit(sentMessage(text: 'original'));

    composer.setCommand(Command(name: 'giphy'));

    expect(composer.value.command, isNull);
  });

  test('clearQuote removes the quote and keeps the command', () {
    final composer = _composer(FakeChannel())
      ..setCommand(_giphy)
      ..quote(sentMessage(id: 'quoted'));

    composer.clearQuote();

    expect((composer.value.quotedMessage, composer.value.command), (null, _giphy));
  });

  test('clearQuote keeps the text', () {
    final composer = _composer(FakeChannel(), text: 'hi')..quote(sentMessage(id: 'quoted'));

    composer.clearQuote();

    expect((composer.value.quotedMessage, composer.value.text), (null, 'hi'));
  });

  test('reply quotes the message', () {
    final quoted = sentMessage();
    final composer = _composer(FakeChannel());

    composer.quote(quoted);

    expect(composer.value.quotedMessage, quoted);
  });

  test('reply keeps the text', () {
    final composer = _composer(FakeChannel(), text: 'hi');

    composer.quote(sentMessage());

    expect(composer.value.text, 'hi');
  });

  test('reply keeps a command that is not a moderation command', () {
    final composer = _composer(FakeChannel())..setCommand(_giphy);

    composer.quote(sentMessage());

    expect(composer.value.command, _giphy);
  });

  test('reply puts back what was written before a moderation command', () {
    final composer = _composer(FakeChannel(), text: 'before')..setCommand(_ban);

    composer.quote(sentMessage());

    expect(composer.value.text, 'before');
  });

  test('a command picked after a reply cleared a moderation command restores what was written before it', () {
    final composer = _composer(FakeChannel(), text: 'before')..setCommand(_ban);
    composer.quote(sentMessage());
    composer.textEditingController.text = 'written later';
    composer.setCommand(_giphy);

    composer.clearCommand();

    expect(composer.value.text, 'written later');
  });

  test('reply clears a moderation command', () {
    final composer = _composer(FakeChannel())..setCommand(_ban);

    composer.quote(sentMessage());

    expect(composer.value.command, isNull);
  });

  test('cancelEdit leaves a quote alone', () {
    final quoted = sentMessage(id: 'quoted');
    final composer = _composer(FakeChannel(), text: 'hi')..quote(quoted);

    composer.cancelEdit();

    expect((composer.value.text, composer.value.quotedMessage), ('hi', quoted));
  });

  test('the quoted message deleted elsewhere leaves the reply', () async {
    final channel = FakeChannel();
    final quoted = sentMessage();
    final composer = _composer(channel)..quote(quoted);

    channel.emit(Event(type: EventType.messageDeleted, message: quoted));
    await pumpEventQueue();

    expect(composer.value.quotedMessage, isNull);
  });

  test('the quoted message updated elsewhere replaces the quote', () async {
    final channel = FakeChannel();
    final quoted = sentMessage(text: 'v1');
    final composer = _composer(channel)..quote(quoted);

    channel.emit(
      Event(
        type: EventType.messageUpdated,
        message: quoted.copyWith(text: 'v2'),
      ),
    );
    await pumpEventQueue();

    expect(composer.value.quotedMessage?.text, 'v2');
  });

  test('another message updated elsewhere leaves the quote', () async {
    final channel = FakeChannel();
    final quoted = sentMessage();
    final composer = _composer(channel)..quote(quoted);

    channel.emit(
      Event(
        type: EventType.messageUpdated,
        message: sentMessage(id: 'other', text: 'v2'),
      ),
    );
    await pumpEventQueue();

    expect(composer.value.quotedMessage, quoted);
  });

  test('clear empties the composer, quote and all', () {
    final composer = _composer(FakeChannel(), value: const MessageComposerValue(alsoSendToChannel: true), text: 'hi')
      ..quote(sentMessage());

    composer.clear();

    expect(composer.value, MessageComposerValue(id: composer.value.id));
  });

  test('setCommand clears the typed text', () {
    final composer = _composer(FakeChannel(), text: '/gi');

    composer.setCommand(_giphy);

    expect(composer.value.text, isEmpty);
  });

  test('setCommand makes the message run the command', () {
    final composer = _composer(FakeChannel());

    composer.setCommand(_giphy);

    expect(composer.value.command, _giphy);
  });

  test('sendMessage of a command sends its name', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)..setCommand(_giphy);
    composer.textEditingController.text = 'cats';

    await composer.sendMessage();

    expect((channel.sent.single.message.command, channel.sent.single.message.text), ('giphy', 'cats'));
  });

  test('a value given with a command but nothing set aside takes another command', () {
    final composer = _composer(
      FakeChannel(),
      value: MessageComposerValue(text: 'hello', command: _giphy),
    );

    composer
      ..setCommand(_giphy)
      ..setCommand(_ban)
      ..clearCommand();

    expect((composer.value.text, composer.value.command), ('hello', null));
  });

  test('clearCommand puts back what was written before the command', () {
    final composer = _composer(FakeChannel(), text: 'before')..setCommand(_giphy);

    composer.clearCommand();

    expect(composer.value.text, 'before');
  });

  test('clearCommand drops the /query typed to pick the command', () {
    final composer = _composer(FakeChannel(), text: 'hello /gi')..setCommand(_giphy);

    composer.clearCommand();

    expect(composer.value.text, 'hello ');
  });

  test('clearCommand puts back the attachments set aside for the command', () async {
    final composer = _composer(FakeChannel());
    await composer.addAttachments([_file()]);
    composer.setCommand(_giphy);

    composer.clearCommand();

    expect(composer.value.attachments, hasLength(1));
  });

  test('clearCommand drops a command set without anything set aside', () {
    final composer = _composer(
      FakeChannel(),
      value: MessageComposerValue(command: _giphy),
    );

    composer.clearCommand();

    expect(composer.value.command, isNull);
  });

  test('validateCommand refuses a command while editing', () {
    final composer = _composer(FakeChannel())..edit(sentMessage());

    expect(composer.validateCommand(_giphy), CommandBlockedReason.editing);
  });

  test('validateCommand refuses a moderation command in a reply', () {
    final composer = _composer(FakeChannel())..quote(sentMessage());

    expect(composer.validateCommand(_ban), CommandBlockedReason.quoting);
  });

  test('validateCommand allows other commands in a reply', () {
    final composer = _composer(FakeChannel())..quote(sentMessage());

    expect(composer.validateCommand(_giphy), isNull);
  });

  test('a new controller continues from the value and text it is given', () {
    final quoted = sentMessage();
    final first = _composer(FakeChannel(), text: 'typed')..quote(quoted);

    final second = _composer(FakeChannel(), value: first.value, text: first.value.text);

    expect((second.value.text, second.value.quotedMessage), ('typed', quoted));
  });

  test('setCommand again during a command keeps what was written before the first one', () {
    final composer = _composer(FakeChannel(), text: 'before')..setCommand(_giphy);
    composer.setCommand(_ban);

    composer.clearCommand();

    expect(composer.value.text, 'before');
  });

  test('setCommand keeps the quote', () {
    final quoted = sentMessage();
    final composer = _composer(FakeChannel())..quote(quoted);

    composer.setCommand(_ban);

    expect(composer.value.quotedMessage, quoted);
  });

  test('sendMessage of a command empties the composer, dropping what was set aside', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'before')..setCommand(_giphy);
    composer.textEditingController.text = 'cats';

    await composer.sendMessage();

    expect(composer.value.text, isEmpty);
  });
}

final _giphy = Command(name: 'giphy', set: CommandSet.fun);
final _ban = Command(name: 'ban', set: CommandSet.moderation);

Attachment _file() => Attachment(
  type: AttachmentType.file,
  file: AttachmentFile(size: 10, path: '/tmp/report.pdf'),
);

StreamMessageComposerController _composer(
  FakeChannel channel, {
  MessageComposerValue value = const MessageComposerValue(),
  String? text,
}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    value: value.copyWith(text: text ?? value.text),
  );
  addTearDown(composer.dispose);
  return composer;
}
