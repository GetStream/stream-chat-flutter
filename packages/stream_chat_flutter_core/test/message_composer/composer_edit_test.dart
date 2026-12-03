import 'dart:async';

// ignore_for_file: cascade_invocations

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

void main() {
  test('a quote set aside for an edit is gone once its message is deleted', () async {
    final channel = FakeChannel();
    final quoted = sentMessage(id: 'quoted');
    final composer = _composer(channel)
      ..quote(quoted)
      ..edit(sentMessage(id: 'edited'));

    channel.emit(Event(type: EventType.messageDeleted, message: quoted));
    await pumpEventQueue();
    composer.cancelEdit();

    expect(composer.value.quotedMessage, isNull);
  });

  test('a quote set aside for an edit follows an update of its message', () async {
    final channel = FakeChannel();
    final quoted = sentMessage(id: 'quoted', text: 'before');
    final composer = _composer(channel)
      ..quote(quoted)
      ..edit(sentMessage(id: 'edited'));

    channel.emit(
      Event(
        type: EventType.messageUpdated,
        message: quoted.copyWith(text: 'after'),
      ),
    );
    await pumpEventQueue();
    composer.cancelEdit();

    expect(composer.value.quotedMessage?.text, 'after');
  });

  test('edit puts the message text into the composer', () {
    final composer = _composer(FakeChannel(), text: 'my draft');

    composer.edit(sentMessage(text: 'original'));

    expect(composer.value.text, 'original');
  });

  test('edit switches to editing the message', () {
    final original = sentMessage();
    final composer = _composer(FakeChannel());

    composer.edit(original);

    expect(composer.value.messageBeingEdited, original);
  });

  test('edit puts the message attachments into the composer, apart from its link preview', () {
    final file = Attachment(type: AttachmentType.file, title: 'report');
    final preview = Attachment(ogScrapeUrl: 'https://getstream.io');
    final composer = _composer(FakeChannel());

    composer.edit(sentMessage(text: 'see https://getstream.io').copyWith(attachments: [file, preview]));

    expect(composer.value.attachments, [file]);
    expect(composer.value.linkPreview, preview);
  });

  test('edit keeps the link preview of the message without fetching it again', () async {
    final channel = FakeChannel();
    final preview = Attachment(ogScrapeUrl: 'https://getstream.io', title: 'original preview');
    final composer = _composer(channel);

    composer.edit(sentMessage(text: 'see https://getstream.io').copyWith(attachments: [preview]));
    await pumpEventQueue();

    expect(composer.value.linkPreview, preview);
    expect(channel.client.enrichedUrls, isEmpty);
  });

  test('edit lets an @here of the message be removed', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)..edit(sentMessage(text: '@here hi').copyWith(mentionedHere: true));

    composer.removeMention(const StreamHereMention());
    await composer.sendMessage();

    expect(channel.updated.single.message.mentionedHere, isNot(true));
  });

  test('sendMessage of an edit updates the original message', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)..edit(sentMessage(id: 'sent-1'));
    composer.textEditingController.text = 'changed';

    await composer.sendMessage();

    final updated = channel.updated.single.message;
    expect((updated.id, updated.text), ('sent-1', 'changed'));
  });

  test('sendMessage of an edit sends nothing new', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)..edit(sentMessage());

    await composer.sendMessage();

    expect(channel.sent, isEmpty);
  });

  test('sendMessage of an edit keeps the custom fields the original was sent with', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)..edit(sentMessage().copyWith(extraData: {'priority': 'high'}));

    await composer.sendMessage();

    expect(channel.updated.single.message.extraData['priority'], 'high');
  });

  test('sendMessage of an edit tells onSend it is an edit', () async {
    final edits = <MessageComposerSendKind>[];
    final config = StreamMessageComposerConfig(
      interceptors: [
        HookInterceptor(
          send: (details) {
            edits.add(details.kind);
            return details.message;
          },
        ),
      ],
    );
    final composer = _composer(FakeChannel(), config: config)..edit(sentMessage());
    await pumpEventQueue();

    await composer.sendMessage();

    expect(edits, [MessageComposerSendKind.edit]);
  });

  test('sendMessage of an edit puts back what was written before the edit', () async {
    final composer = _composer(FakeChannel(), text: 'my draft')..edit(sentMessage());

    await composer.sendMessage();

    expect((composer.value.text, composer.isEditing), ('my draft', false));
  });

  test('sendMessage of an edit whose message is updated meanwhile still puts back what was written', () async {
    final channel = FakeChannel();
    final hook = Completer<void>();
    final config = StreamMessageComposerConfig(
      interceptors: [
        HookInterceptor(
          send: (details) async {
            await hook.future;
            return details.message;
          },
        ),
      ],
    );
    final edited = sentMessage(text: 'original');
    final composer = _composer(channel, config: config, text: 'my draft')..edit(edited);
    await pumpEventQueue();
    final sending = composer.sendMessage();

    channel.emit(Event(type: EventType.messageUpdated, message: edited.copyWith(pinned: true)));
    await pumpEventQueue();
    hook.complete();
    await sending;

    expect((composer.value.text, composer.isEditing), ('my draft', false));
  });

  test('sendMessage of an edit with nothing written before it empties the composer', () async {
    final message = sentMessage();
    final composer = _composer(FakeChannel())..edit(message);

    await composer.sendMessage();

    expect((composer.value.text, composer.isEditing), ('', false));
    expect(composer.value.id, isNot(message.id));
  });

  test('sendMessage of an edit keeps the saved draft', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'my draft')..edit(sentMessage());

    await composer.sendMessage();
    await pumpEventQueue();

    expect(channel.deletedDrafts, isEmpty);
  });

  test('sendMessage of an edit keeps the original role mentions still in the text', () async {
    final channel = FakeChannel();
    final original = sentMessage(text: 'hi @admins').copyWith(mentionedRoles: ['admins', 'moderators']);
    final composer = _composer(channel)..edit(original);

    await composer.sendMessage();

    expect(channel.updated.single.message.mentionedRoles, ['admins']);
  });

  test('sendMessage of an edit drops @here once its text is deleted', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)..edit(sentMessage(text: 'hi @here').copyWith(mentionedHere: true));
    composer.textEditingController.text = 'hi';

    await composer.sendMessage();

    expect(channel.updated.single.message.mentionedHere, isFalse);
  });

  test('sendMessage of an edit is not slowed by slow mode', () async {
    final channel = FakeChannel(cooldown: 30);
    final composer = _composer(channel, text: 'first');
    await composer.sendMessage();
    composer.edit(sentMessage());

    final result = await composer.sendMessage();

    expect(result, isA<SendSucceeded>());
  });

  test("send of an edit of another user's message needs the right to update any message", () async {
    final composer = _composer(FakeChannel())..edit(sentMessage(user: User(id: 'someone-else')));

    final result = await composer.sendMessage();

    expect(result, const SendBlocked(SendBlockedReason.noPermission));
  });

  test("send of an edit of another user's message goes ahead with the right to update any message", () async {
    final channel = FakeChannel(capabilities: [...allCapabilities, ChannelCapability.updateAnyMessage]);
    final composer = _composer(channel)..edit(sentMessage(user: User(id: 'someone-else')));

    final result = await composer.sendMessage();

    expect(result, isA<SendSucceeded>());
  });

  test('sendMessage of an edit of a poll with no text goes ahead', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)
      ..edit(
        sentMessage(text: '').copyWith(
          poll: Poll(name: 'Lunch?', options: []),
        ),
      );

    final result = await composer.sendMessage();

    expect(result, isA<SendSucceeded>());
  });

  test('sendMessage of an edit of a reply keeps its quote', () async {
    final channel = FakeChannel();
    final reply = sentMessage().copyWith(
      quotedMessageId: 'quoted',
      quotedMessage: sentMessage(id: 'quoted'),
    );
    final composer = _composer(channel)..edit(reply);

    await composer.sendMessage();

    expect(channel.updated.single.message.quotedMessageId, 'quoted');
  });

  test('an edit shows the message being edited, not its quote', () {
    final reply = sentMessage().copyWith(
      quotedMessageId: 'quoted',
      quotedMessage: sentMessage(id: 'quoted'),
    );
    final composer = _composer(FakeChannel())..edit(reply);

    expect((composer.value.messageBeingEdited, composer.value.quotedMessage), (reply, null));
  });

  test('cancelEdit of an edit taken over by another controller puts back what was written before it', () {
    final channel = FakeChannel();
    final first = StreamMessageComposerController(
      channel: channel,
      value: const MessageComposerValue(text: 'my draft'),
    )..edit(sentMessage());
    final second = StreamMessageComposerController(channel: channel, value: first.value);
    first.dispose();
    addTearDown(second.dispose);

    second.cancelEdit();

    expect(second.value.text, 'my draft');
  });

  test('the edited message updated elsewhere keeps what was written before the edit', () async {
    final channel = FakeChannel();
    final original = sentMessage(text: 'v1');
    final composer = _composer(channel, text: 'my draft')..edit(original);
    channel.emit(
      Event(
        type: EventType.messageUpdated,
        message: original.copyWith(text: 'v2'),
      ),
    );
    await pumpEventQueue();

    composer.cancelEdit();

    expect(composer.value.text, 'my draft');
  });

  test('edit takes the id of the edited message', () {
    final composer = _composer(FakeChannel());
    final message = sentMessage(text: 'original');

    composer.edit(message);

    expect(composer.value.id, message.id);
  });

  test('a message written after cancelEdit does not take the id of the edited message', () {
    final composer = _composer(FakeChannel());
    final message = sentMessage(text: 'original');
    composer.edit(message);

    composer.cancelEdit();

    expect(composer.value.id, isNot(message.id));
  });

  test('cancelEdit puts back the id of what was written before the edit', () {
    final composer = _composer(FakeChannel(), text: 'my draft');
    final id = composer.value.id;
    composer.edit(sentMessage());

    composer.cancelEdit();

    expect(composer.value.id, id);
  });

  test('cancelEdit puts back what was written before it', () {
    final composer = _composer(FakeChannel(), text: 'my draft')..edit(sentMessage());

    composer.cancelEdit();

    expect((composer.value.text, composer.isEditing), ('my draft', false));
  });

  test('clear during an edit keeps the edit and what was written before it', () {
    final composer = _composer(FakeChannel(), text: 'my draft')..edit(sentMessage());

    composer.clear();
    final cleared = (composer.value.text, composer.isEditing);
    composer.cancelEdit();

    expect((cleared, composer.value.text), (('', true), 'my draft'));
  });

  test('sendMessage of an edit of a message that never reached the server sends it as new', () async {
    final channel = FakeChannel();
    final unsent = Message(id: 'local-1', text: 'typo', user: signedInUser).copyWith(
      state: MessageState.sendingFailed(skipPush: false, skipEnrichUrl: false),
    );
    final composer = _composer(channel)..edit(unsent);

    await composer.sendMessage();

    expect((channel.sent.length, channel.updated.length), (1, 0));
  });

  test('a reply during an edit leaves the edit', () {
    final quoted = sentMessage(id: 'quoted');
    final composer = _composer(FakeChannel(), text: 'my draft')..edit(sentMessage());

    composer.quote(quoted);

    expect((composer.value.text, composer.value.quotedMessage), ('my draft', quoted));
  });

  test('the edited message deleted elsewhere ends the edit', () async {
    final channel = FakeChannel();
    final original = sentMessage();
    final composer = _composer(channel, text: 'my draft')..edit(original);

    channel.emit(Event(type: EventType.messageDeleted, message: original));
    await pumpEventQueue();

    expect((composer.value.text, composer.isEditing), ('my draft', false));
  });

  test('the edited message updated elsewhere becomes the message being edited', () async {
    final channel = FakeChannel();
    final original = sentMessage(text: 'v1');
    final composer = _composer(channel)..edit(original);

    channel.emit(
      Event(
        type: EventType.messageUpdated,
        message: original.copyWith(text: 'v2'),
      ),
    );
    await pumpEventQueue();

    expect(composer.value.messageBeingEdited?.text, 'v2');
  });

  test('edit again during an edit keeps what was written before the first one', () {
    final composer = _composer(FakeChannel(), text: 'my draft')..edit(sentMessage(id: 'a'));
    composer.edit(sentMessage(id: 'b'));

    composer.cancelEdit();

    expect(composer.value.text, 'my draft');
  });

  test('the edited message updated elsewhere keeps what is being typed', () async {
    final channel = FakeChannel();
    final original = sentMessage(text: 'v1');
    final composer = _composer(channel)..edit(original);
    composer.textEditingController.text = 'my change';

    channel.emit(
      Event(
        type: EventType.messageUpdated,
        message: original.copyWith(text: 'v2'),
      ),
    );
    await pumpEventQueue();

    expect(composer.value.text, 'my change');
  });

  test('a new message after canceling an edit set directly has an id of its own', () async {
    final channel = FakeChannel();
    final edited = sentMessage();
    final composer = _composer(channel);
    composer.value = MessageComposerValue.fromMessage(
      edited,
    ).copyWith(mode: EditingMode(edited, beforeEdit: const MessageComposerValue()));

    composer.cancelEdit();
    composer.textEditingController.text = 'brand new';
    await composer.sendMessage();

    expect(channel.sent.single.message.id, isNot(edited.id));
  });

  test('a new message after sending an edit set directly has an id of its own', () async {
    final channel = FakeChannel();
    final edited = sentMessage();
    final composer = _composer(channel);
    composer.value = MessageComposerValue.fromMessage(
      edited,
    ).copyWith(mode: EditingMode(edited, beforeEdit: const MessageComposerValue()));
    composer.textEditingController.text = 'changed';
    await composer.sendMessage();

    composer.textEditingController.text = 'brand new';
    await composer.sendMessage();

    expect(channel.sent.single.message.id, isNot(edited.id));
  });
}

StreamMessageComposerController _composer(
  FakeChannel channel, {
  StreamMessageComposerConfig config = const StreamMessageComposerConfig(),
  String? text,
}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    config: config,
    value: MessageComposerValue(text: text ?? ''),
  );
  addTearDown(composer.dispose);
  return composer;
}
