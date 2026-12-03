// ignore_for_file: cascade_invocations

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

void main() {
  test('toMessage carries the text', () {
    final composer = _composer(FakeChannel(), text: 'hello');

    expect(composer.value.toMessage().text, 'hello');
  });

  test('toMessage with a parent goes to its thread', () {
    const value = MessageComposerValue(text: 'reply');

    expect(value.toMessage(parentId: 'parent').parentId, 'parent');
  });

  test('toMessage shows a thread reply in the channel when asked', () {
    const value = MessageComposerValue(text: 'reply', alsoSendToChannel: true);

    expect(value.toMessage(parentId: 'parent').showInChannel, isTrue);
  });

  test('sendMessage in a thread sends to the thread after the value is replaced', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, parentId: 'parent');

    composer.value = const MessageComposerValue(text: 'reply');
    await composer.sendMessage();

    expect(channel.sent.single.message.parentId, 'parent');
  });

  test('toMessage carries the link preview as an attachment', () {
    final preview = Attachment(ogScrapeUrl: 'https://getstream.io');
    final composer = _composer(
      FakeChannel(),
      value: MessageComposerValue(text: 'https://getstream.io', linkPreview: preview),
    );

    expect(composer.value.toMessage().attachments, [preview]);
  });

  test('toMessage quotes the message being replied to', () {
    final composer = _composer(FakeChannel(), text: 'yes')..quote(sentMessage(id: 'quoted'));

    expect(composer.value.toMessage().quotedMessageId, 'quoted');
  });

  test('toMessage of an edit is the original message with the changes', () {
    final composer = _composer(FakeChannel())..edit(sentMessage(id: 'sent-1', text: 'v1'));
    composer.textEditingController.text = 'v2';

    final message = composer.value.toMessage();

    expect((message.id, message.text), ('sent-1', 'v2'));
  });

  test('toMessage is what send sends', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hi @Jane')
      ..addMention(
        StreamUserMention(
          user: User(id: 'jane', name: 'Jane'),
        ),
      );
    final expected = composer.value.toMessage();

    await composer.sendMessage();

    expect(channel.sent.single.message.mentionedUsers, expected.mentionedUsers);
  });

  test('the validator receives the value with its text', () {
    final texts = <String>[];
    final config = StreamMessageComposerConfig(
      validator: (details) {
        texts.add(details.value.text);
        return null;
      },
    );
    final composer = _composer(FakeChannel(), config: config);

    composer.textEditingController.text = 'checked';
    composer.sendBlockedReason;

    expect(texts.last, 'checked');
  });

  test('toMessage keeps its id while the message is written', () {
    final composer = _composer(FakeChannel(), text: 'h');
    final id = composer.value.toMessage().id;

    composer.textEditingController.text = 'hello';

    expect(composer.value.toMessage().id, id);
  });

  test('toMessage has the same id each time it is read', () {
    final composer = _composer(FakeChannel(), text: 'hi');

    expect(composer.value.toMessage().id, composer.value.toMessage().id);
  });

  test('sendMessage sends the message under its id', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hi');
    final id = composer.value.id;

    await composer.sendMessage();

    expect(channel.sent.single.message.id, id);
  });

  test('the next message after a send gets a new id', () async {
    final composer = _composer(FakeChannel(), text: 'hi');
    final id = composer.value.id;

    await composer.sendMessage();

    expect(composer.value.id, isNot(id));
  });

  test('clear starts a new message with a new id', () {
    final composer = _composer(FakeChannel(), text: 'hi');
    final id = composer.value.id;

    composer.clear();

    expect(composer.value.id, isNot(id));
  });

  test('a command keeps the id of the message being written', () {
    final composer = _composer(FakeChannel(), text: 'hi');
    final id = composer.value.id;

    composer.setCommand(Command(name: 'giphy'));

    expect(composer.value.id, id);
  });

  test('a restored draft gets a new id, as the draft may already be sent', () async {
    final channel = FakeChannel()
      ..saveDraftElsewhere(
        Draft(
          channelCid: 'messaging:test',
          createdAt: DateTime(2026),
          message: DraftMessage(id: 'draft-1', text: 'saved'),
        ),
      );
    final composer = _composer(channel);

    await pumpEventQueue();

    expect((composer.value.text, composer.value.id == 'draft-1'), ('saved', false));
  });

  test("a value without an id set during an edit does not take the edited message's id", () {
    final composer = _composer(FakeChannel());
    final message = sentMessage(text: 'original');
    composer.edit(message);

    composer.value = const MessageComposerValue(text: 'x');

    expect(composer.value.id, allOf(isNotNull, isNot(message.id)));
  });

  test('selection sets the selection of the text being written', () {
    final composer = _composer(FakeChannel(), text: 'hello');

    composer.selection = const TextSelection.collapsed(offset: 2);

    expect(composer.textEditingController.selection, const TextSelection.collapsed(offset: 2));
  });
}

StreamMessageComposerController _composer(
  FakeChannel channel, {
  StreamMessageComposerConfig config = const StreamMessageComposerConfig(),
  String? parentId,
  MessageComposerValue value = const MessageComposerValue(),
  String? text,
}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    config: config,
    parentId: parentId,
    value: value.copyWith(text: text ?? value.text),
  );
  addTearDown(composer.dispose);
  return composer;
}
