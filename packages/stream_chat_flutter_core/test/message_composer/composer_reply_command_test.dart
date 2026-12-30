// ignore_for_file: cascade_invocations

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

void main() {
  test('edit clears the quote and the command', () {
    final composer = _composer(FakeChannel())
      ..quote(sentMessage(id: 'quoted'))
      ..setCommand(_giphy);

    composer.edit(sentMessage(text: 'typo'));

    expect(composer.value.quotedMessage, isNull);
    expect(composer.value.command, isNull);
  });

  test('cancelEdit puts back the quote set before the edit', () {
    final composer = _composer(FakeChannel(), text: 'hi')
      ..quote(sentMessage(id: 'quoted'))
      ..edit(sentMessage(text: 'typo'));

    composer.cancelEdit();

    expect(composer.value.quotedMessage?.id, 'quoted');
  });

  test('setCommand while editing returns why the command cannot be set, and sets nothing', () {
    final composer = _composer(FakeChannel())..edit(sentMessage());

    final reason = composer.setCommand(_giphy);

    expect(reason, CommandBlockedReason.editing);
    expect(composer.value.command, isNull);
  });

  test('setCommand returns null once the command is set', () {
    final composer = _composer(FakeChannel());

    expect(composer.setCommand(_giphy), isNull);
  });

  test('clearCommand puts back the mentions set aside for the command', () {
    final jane = User(id: 'jane', name: 'Jane');
    final composer = _composer(FakeChannel(), text: '@Jane ')..addMention(StreamUserMention(user: jane));

    composer.setCommand(_giphy);
    composer.clearCommand();

    expect(composer.value.mentions, [StreamUserMention(user: jane)]);
  });

  test('setCommand keeps sending a thread reply to the channel too', () {
    final composer = _composer(FakeChannel(), value: const MessageComposerValue(alsoSendToChannel: true));

    composer.setCommand(_giphy);

    expect(composer.value.alsoSendToChannel, isTrue);
  });

  test('clearCommand keeps alsoSendToChannel as it was set during the command', () {
    final composer = _composer(FakeChannel(), value: const MessageComposerValue(alsoSendToChannel: true))
      ..setCommand(_giphy)
      ..alsoSendToChannel = false;

    composer.clearCommand();

    expect(composer.value.alsoSendToChannel, isFalse);
  });

  test('quote during an edit notifies its listeners once', () {
    final composer = _composer(FakeChannel())..edit(sentMessage(text: 'original'));
    var notified = 0;
    composer.addListener(() => notified += 1);

    composer.quote(sentMessage(id: 'quoted'));

    expect(notified, 1);
  });

  test('clearQuote removes the quote', () {
    final composer = _composer(FakeChannel())..quote(sentMessage(id: 'quoted'));

    composer.clearQuote();

    expect(composer.value.quotedMessage, isNull);
  });

  test('clearQuote keeps the command', () {
    final composer = _composer(FakeChannel())
      ..setCommand(_giphy)
      ..quote(sentMessage(id: 'quoted'));

    composer.clearQuote();

    expect(composer.value.command, _giphy);
  });

  test('clearQuote keeps the text', () {
    final composer = _composer(FakeChannel(), text: 'hi')..quote(sentMessage(id: 'quoted'));

    composer.clearQuote();

    expect(composer.value.text, 'hi');
  });

  test('quote sets the quoted message', () {
    final quoted = sentMessage();
    final composer = _composer(FakeChannel());

    composer.quote(quoted);

    expect(composer.value.quotedMessage, quoted);
  });

  test('quote keeps the text', () {
    final composer = _composer(FakeChannel(), text: 'hi');

    composer.quote(sentMessage());

    expect(composer.value.text, 'hi');
  });

  test('quote keeps a command that is not a moderation command', () {
    final composer = _composer(FakeChannel())..setCommand(_giphy);

    composer.quote(sentMessage());

    expect(composer.value.command, _giphy);
  });

  test('quote puts back what was written before a moderation command', () {
    final composer = _composer(FakeChannel(), text: 'before')..setCommand(_ban);

    composer.quote(sentMessage());

    expect(composer.value.text, 'before');
  });

  test('a command picked after quote cleared a moderation command restores what was written before it', () {
    final composer = _composer(FakeChannel(), text: 'before')..setCommand(_ban);
    composer.quote(sentMessage());
    composer.textEditingController.text = 'written later';
    composer.setCommand(_giphy);

    composer.clearCommand();

    expect(composer.value.text, 'written later');
  });

  test('quote clears a moderation command', () {
    final composer = _composer(FakeChannel())..setCommand(_ban);

    composer.quote(sentMessage());

    expect(composer.value.command, isNull);
  });

  test('cancelEdit leaves a quote alone', () {
    final quoted = sentMessage(id: 'quoted');
    final composer = _composer(FakeChannel(), text: 'hi')..quote(quoted);

    composer.cancelEdit();

    expect(composer.value.text, 'hi');
    expect(composer.value.quotedMessage, quoted);
  });

  test('the quoted message deleted elsewhere removes the quote', () async {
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

    final sent = channel.sent.single.message;
    expect(sent.command, 'giphy');
    expect(sent.text, 'cats');
  });

  test('clearCommand after switching commands puts back the text of a value given with a command', () {
    final composer = _composer(
      FakeChannel(),
      value: MessageComposerValue(text: 'hello', command: _giphy),
    );

    composer
      ..setCommand(_giphy)
      ..setCommand(_ban)
      ..clearCommand();

    expect(composer.value.text, 'hello');
    expect(composer.value.command, isNull);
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

  test('commandBlockedReason refuses a command while editing', () {
    final composer = _composer(FakeChannel())..edit(sentMessage());

    expect(composer.commandBlockedReason(_giphy), CommandBlockedReason.editing);
  });

  test('commandBlockedReason refuses a moderation command in a reply', () {
    final composer = _composer(FakeChannel())..quote(sentMessage());

    expect(composer.commandBlockedReason(_ban), CommandBlockedReason.quoting);
  });

  test('commandBlockedReason allows other commands in a reply', () {
    final composer = _composer(FakeChannel())..quote(sentMessage());

    expect(composer.commandBlockedReason(_giphy), isNull);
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
