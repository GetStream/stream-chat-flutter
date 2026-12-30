// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:fake_async/fake_async.dart';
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

  test('edit does not fetch the link preview of the message again', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final preview = Attachment(ogScrapeUrl: 'https://getstream.io', title: 'original preview');
      final composer = _composer(channel);

      composer.edit(sentMessage(text: 'see https://getstream.io').copyWith(attachments: [preview]));
      async.elapse(const Duration(seconds: 1));

      expect(channel.client.enrichedUrls, isEmpty);
    });
  });

  test('updateMessage with skipPush updates it without a push notification', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)..edit(sentMessage(text: 'hi'));

    await composer.updateMessage(skipPush: true);

    expect(channel.updated.single.skipPush, isTrue);
  });

  test('edit lets an @here of the message be removed', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)..edit(sentMessage(text: '@here hi').copyWith(mentionedHere: true));

    composer.removeMention(const StreamHereMention());
    await composer.updateMessage();

    expect(channel.updated.single.message.mentionedHere, isNot(true));
  });

  test('updateMessage updates the original message', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)..edit(sentMessage(id: 'sent-1'));
    composer.textEditingController.text = 'changed';

    await composer.updateMessage();

    final updated = channel.updated.single.message;
    expect(updated.id, 'sent-1');
    expect(updated.text, 'changed');
  });

  test('updateMessage sends nothing new', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)..edit(sentMessage());

    await composer.updateMessage();

    expect(channel.sent, isEmpty);
  });

  test('updateMessage keeps the custom fields the original was sent with', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)..edit(sentMessage().copyWith(custom: {'priority': 'high'}));

    await composer.updateMessage();

    expect(channel.updated.single.message.custom['priority'], 'high');
  });

  test('updateMessage puts back what was written before the edit', () async {
    final composer = _composer(FakeChannel(), text: 'my draft')..edit(sentMessage());

    await composer.updateMessage();

    expect(composer.isEditing, isFalse);
    expect(composer.value.text, 'my draft');
  });

  test('updateMessage of an edit whose message is updated meanwhile still puts back what was written', () async {
    final channel = FakeChannel();
    final gate = Completer<void>();
    channel.sendGate = gate;
    final edited = sentMessage(text: 'original');
    final composer = _composer(channel, text: 'my draft')..edit(edited);
    await pumpEventQueue();
    final sending = composer.updateMessage();

    channel.emit(Event(type: EventType.messageUpdated, message: edited.copyWith(pinned: true)));
    await pumpEventQueue();
    gate.complete();
    await sending;

    expect(composer.isEditing, isFalse);
    expect(composer.value.text, 'my draft');
  });

  test('updateMessage of an edit with nothing written before it ends the edit', () async {
    final composer = _composer(FakeChannel())..edit(sentMessage());

    await composer.updateMessage();

    expect(composer.isEditing, isFalse);
  });

  test('updateMessage of an edit with nothing written before it empties the composer', () async {
    final composer = _composer(FakeChannel())..edit(sentMessage());

    await composer.updateMessage();

    expect(composer.value.text, isEmpty);
  });

  test('updateMessage of an edit with nothing written before it starts a new message', () async {
    final message = sentMessage();
    final composer = _composer(FakeChannel())..edit(message);

    await composer.updateMessage();

    expect(composer.value.id, isNot(message.id));
  });

  test('updateMessage keeps the saved draft', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'my draft')..edit(sentMessage());

    await composer.updateMessage();
    await pumpEventQueue();

    expect(channel.deletedDrafts, isEmpty);
  });

  test('updateMessage keeps the original role mentions still in the text', () async {
    final channel = FakeChannel();
    final original = sentMessage(text: 'hi @admins').copyWith(mentionedRoles: ['admins', 'moderators']);
    final composer = _composer(channel)..edit(original);

    await composer.updateMessage();

    expect(channel.updated.single.message.mentionedRoles, ['admins']);
  });

  test('updateMessage drops @here once its text is deleted', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)..edit(sentMessage(text: 'hi @here').copyWith(mentionedHere: true));
    composer.textEditingController.text = 'hi';

    await composer.updateMessage();

    expect(channel.updated.single.message.mentionedHere, isFalse);
  });

  test('updateMessage is not slowed by slow mode', () async {
    final channel = FakeChannel(cooldown: 30);
    final composer = _composer(channel, text: 'first');
    await composer.sendMessage();
    await pumpEventQueue();
    composer.edit(sentMessage());

    final result = await composer.updateMessage();

    expect(composer.cooldown.value, greaterThan(Duration.zero));
    expect(result, isA<SendSucceeded>());
  });

  test("canSend allows an edit of another user's message without the right to update it", () {
    final composer = _composer(FakeChannel())..edit(sentMessage(user: User(id: 'someone-else')));

    expect(composer.canSend, isTrue);
  });

  test("updateMessage sends an edit of another user's message without the right to update it", () async {
    final composer = _composer(FakeChannel())..edit(sentMessage(user: User(id: 'someone-else')));

    final result = await composer.updateMessage();

    expect(result, isA<SendSucceeded>());
  });

  test('an edit sends a custom field changed elsewhere while it was edited', () async {
    final channel = FakeChannel();
    final edited = sentMessage().copyWith(custom: {'priority': 'low'});
    final composer = _composer(channel)..edit(edited);

    channel.emit(
      Event(
        type: EventType.messageUpdated,
        message: edited.copyWith(custom: {'priority': 'high'}),
      ),
    );
    await pumpEventQueue();
    await composer.updateMessage();

    expect(channel.updated.single.message.custom['priority'], 'high');
  });

  test('an edit sends its own custom field over one changed elsewhere', () async {
    final channel = FakeChannel();
    final edited = sentMessage().copyWith(custom: {'priority': 'low'});
    final composer = _composer(channel)..edit(edited);
    composer.value = composer.value.copyWith(custom: {'priority': 'urgent'});

    channel.emit(
      Event(
        type: EventType.messageUpdated,
        message: edited.copyWith(custom: {'priority': 'high'}),
      ),
    );
    await pumpEventQueue();
    await composer.updateMessage();

    expect(channel.updated.single.message.custom['priority'], 'urgent');
  });

  test('an edit does not send a custom field taken out of it', () async {
    final channel = FakeChannel();
    final edited = sentMessage().copyWith(custom: {'priority': 'low', 'tag': 'lunch'});
    final composer = _composer(channel)..edit(edited);

    composer.value = composer.value.copyWith(custom: {'tag': 'lunch'});
    await composer.updateMessage();

    expect(channel.updated.single.message.custom, {'tag': 'lunch'});
  });

  test('updateMessage of a poll with no text goes ahead', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)
      ..edit(
        sentMessage(text: '').copyWith(
          poll: Poll(name: 'Lunch?', options: []),
        ),
      );

    final result = await composer.updateMessage();

    expect(result, isA<SendSucceeded>());
  });

  test('updateMessage of a reply keeps its quote', () async {
    final channel = FakeChannel();
    final reply = sentMessage().copyWith(
      quotedMessageId: 'quoted',
      quotedMessage: sentMessage(id: 'quoted'),
    );
    final composer = _composer(channel)..edit(reply);

    await composer.updateMessage();

    expect(channel.updated.single.message.quotedMessageId, 'quoted');
  });

  test('an edit shows the message being edited, not its quote', () {
    final reply = sentMessage().copyWith(
      quotedMessageId: 'quoted',
      quotedMessage: sentMessage(id: 'quoted'),
    );
    final composer = _composer(FakeChannel())..edit(reply);

    expect(composer.value.messageBeingEdited, reply);
    expect(composer.value.quotedMessage, isNull);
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

    expect(composer.isEditing, isFalse);
    expect(composer.value.text, 'my draft');
  });

  test('clear during an edit keeps the edit with nothing written', () {
    final composer = _composer(FakeChannel(), text: 'my draft')..edit(sentMessage());

    composer.clear();

    expect(composer.isEditing, isTrue);
    expect(composer.value.text, isEmpty);
  });

  test('clear during an edit keeps the custom data of the message edited', () {
    final edited = sentMessage().copyWith(custom: const {'mood': 'happy'});
    final composer = _composer(FakeChannel())..edit(edited);

    composer.clear();

    expect(composer.value.custom, {'mood': 'happy'});
  });

  test('cancelEdit after clear puts back what was written before the edit', () {
    final composer = _composer(FakeChannel(), text: 'my draft')
      ..edit(sentMessage())
      ..clear();

    composer.cancelEdit();

    expect(composer.value.text, 'my draft');
  });

  test('updateMessage of a message that never reached the server sends it as new', () async {
    final channel = FakeChannel();
    final unsent = Message(id: 'local-1', text: 'typo', user: signedInUser).copyWith(
      state: MessageState.sendingFailed(skipPush: false, skipEnrichUrl: false),
    );
    final composer = _composer(channel)..edit(unsent);

    await composer.updateMessage();

    expect(channel.sent, hasLength(1));
    expect(channel.updated, isEmpty);
  });

  test('a reply during an edit leaves the edit', () {
    final composer = _composer(FakeChannel(), text: 'my draft')..edit(sentMessage());

    composer.quote(sentMessage(id: 'quoted'));

    expect(composer.isEditing, isFalse);
  });

  test('a reply during an edit puts back what was written before it', () {
    final composer = _composer(FakeChannel(), text: 'my draft')..edit(sentMessage());

    composer.quote(sentMessage(id: 'quoted'));

    expect(composer.value.text, 'my draft');
  });

  test('a reply during an edit quotes the message', () {
    final quoted = sentMessage(id: 'quoted');
    final composer = _composer(FakeChannel(), text: 'my draft')..edit(sentMessage());

    composer.quote(quoted);

    expect(composer.value.quotedMessage, quoted);
  });

  test('the edited message deleted elsewhere ends the edit', () async {
    final channel = FakeChannel();
    final original = sentMessage();
    final composer = _composer(channel, text: 'my draft')..edit(original);

    channel.emit(Event(type: EventType.messageDeleted, message: original));
    await pumpEventQueue();

    expect(composer.isEditing, isFalse);
    expect(composer.value.text, 'my draft');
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
}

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
