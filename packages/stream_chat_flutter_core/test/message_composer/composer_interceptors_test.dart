// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'drafts_helpers.dart';
import 'fake_chat.dart';

void main() {
  test('onSend runs the interceptors in list order, each on what the one before returned', () async {
    final channel = FakeChannel();
    final composer = _composer(
      channel,
      text: 'hi',
      interceptors: [_appendingOnSend(' a'), _appendingOnSend(' b')],
    );

    await composer.sendMessage();

    expect(channel.sent.single.message.text, 'hi a b');
  });

  test('a null from onSend skips the interceptors after it', () async {
    var reached = false;
    final composer = _composer(
      FakeChannel(),
      text: 'hi',
      interceptors: [
        HookInterceptor(send: (_) => null),
        HookInterceptor(
          send: (details) {
            reached = true;
            return details.message;
          },
        ),
      ],
    );

    final result = await composer.sendMessage();

    expect(result, isA<SendCanceled>());
    expect(reached, isFalse);
  });

  test('a throw from onSend skips the interceptors after it', () async {
    var reached = false;
    final composer = _composer(
      FakeChannel(),
      text: 'hi',
      interceptors: [
        HookInterceptor(send: (_) => throw StateError('no')),
        HookInterceptor(
          send: (details) {
            reached = true;
            return details.message;
          },
        ),
      ],
    );

    final result = await composer.sendMessage();

    expect(result, isA<SendFailed>());
    expect(reached, isFalse);
  });

  test('onSend is given the channel the message goes to', () async {
    final channel = FakeChannel();
    Channel? given;
    final composer = _composer(
      channel,
      text: 'hi',
      interceptors: [
        HookInterceptor(
          send: (details) {
            given = details.channel;
            return details.message;
          },
        ),
      ],
    );

    await composer.sendMessage();

    expect(given, same(channel));
  });

  test('onSendResult tells every interceptor, in list order, how a send ended', () async {
    final told = <(String, MessageComposerSendResult)>[];
    final composer = _composer(
      FakeChannel(),
      text: 'hi',
      interceptors: [
        HookInterceptor(sendResult: (details) => told.add(('a', details.result))),
        HookInterceptor(sendResult: (details) => told.add(('b', details.result))),
      ],
    );

    await composer.sendMessage();

    expect(told.map((it) => it.$1), ['a', 'b']);
    expect(told.map((it) => it.$2), everyElement(isA<SendSucceeded>()));
  });

  test('onSendResult is told of a blocked send', () async {
    final results = <MessageComposerSendResult>[];
    final composer = _composer(
      FakeChannel(),
      interceptors: [HookInterceptor(sendResult: (details) => results.add(details.result))],
    );

    await composer.sendMessage();

    expect(results.single, const SendBlocked(SendBlockedReason.empty));
  });

  test('onSendResult is told of a canceled send', () async {
    final results = <MessageComposerSendResult>[];
    final composer = _composer(
      FakeChannel(),
      text: 'hi',
      interceptors: [
        HookInterceptor(send: (_) => null, sendResult: (details) => results.add(details.result)),
      ],
    );

    await composer.sendMessage();

    expect(results.single, isA<SendCanceled>());
  });

  test('onSendResult is told a new message is a message', () async {
    final kinds = <MessageComposerSendKind>[];
    final composer = _composer(
      FakeChannel(),
      text: 'hi',
      interceptors: [HookInterceptor(sendResult: (details) => kinds.add(details.kind))],
    );

    await composer.sendMessage();

    expect(kinds, [MessageComposerSendKind.message]);
  });

  test('onSendResult is told an edit is an edit', () async {
    final kinds = <MessageComposerSendKind>[];
    final composer = _composer(
      FakeChannel(),
      interceptors: [HookInterceptor(sendResult: (details) => kinds.add(details.kind))],
    );
    composer.edit(sentMessage());
    await pumpEventQueue();
    composer.text = 'edited';

    await composer.sendMessage();

    expect(kinds, [MessageComposerSendKind.edit]);
  });

  test('onSendResult is told a poll is a poll', () async {
    final kinds = <MessageComposerSendKind>[];
    final composer = _composer(
      FakeChannel(),
      interceptors: [HookInterceptor(sendResult: (details) => kinds.add(details.kind))],
    );

    await composer.sendPoll(
      Poll(
        name: 'Lunch?',
        options: const [PollOption(text: 'Pizza')],
      ),
    );

    expect(kinds, [MessageComposerSendKind.poll]);
  });

  test('a throw from onSendResult is reported, and the interceptors after it are still told', () async {
    var told = false;
    final composer = _composer(
      FakeChannel(),
      text: 'hi',
      interceptors: [
        HookInterceptor(sendResult: (_) => throw StateError('no')),
        HookInterceptor(sendResult: (_) => told = true),
      ],
    );

    final result = await composer.sendMessage();

    expect(result, isA<SendSucceeded>());
    expect(told, isTrue);
  });

  test('onSendResult reports an async error and still tells later interceptors', () async {
    var told = false;
    final composer = _composer(
      FakeChannel(),
      text: 'hi',
      interceptors: [
        HookInterceptor(sendResult: (_) => Future<void>.error(StateError('no'))),
        HookInterceptor(sendResult: (_) => told = true),
      ],
    );

    final result = await composer.sendMessage();
    await pumpEventQueue();

    expect(result, isA<SendSucceeded>());
    expect(told, isTrue);
  });

  test('onSaveDraft runs the interceptors in list order, each on what the one before returned', () async {
    final channel = FakeChannel();
    final composer = _composer(
      channel,
      text: 'hi',
      interceptors: [_appendingOnSave(' a'), _appendingOnSave(' b')],
    );

    await composer.saveDraft();

    expect(channel.savedDrafts.single.text, 'hi a b');
  });

  test('a null from onSaveDraft skips the interceptors after it, and nothing is saved', () async {
    final channel = FakeChannel();
    var reached = false;
    final composer = _composer(
      channel,
      text: 'hi',
      interceptors: [
        HookInterceptor(saveDraft: (_) => null),
        HookInterceptor(
          saveDraft: (details) {
            reached = true;
            return details.message;
          },
        ),
      ],
    );

    await composer.saveDraft();

    expect(channel.savedDrafts, isEmpty);
    expect(reached, isFalse);
  });

  test('a throw from onSaveDraft fails the save, and nothing is saved', () async {
    final channel = FakeChannel();
    final composer = _composer(
      channel,
      text: 'hi',
      interceptors: [HookInterceptor(saveDraft: (_) => throw StateError('no'))],
    );

    final result = await composer.saveDraft();

    expect(result.isFailure, isTrue);
    expect(channel.savedDrafts, isEmpty);
  });

  test('onRestoreDraft changes the draft the composer is filled with', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('secret'));
    final composer = _composer(
      channel,
      interceptors: [
        HookInterceptor(
          restoreDraft: (details) => details.message.copyWith(text: '${details.message.text} revealed'),
        ),
      ],
    );
    await pumpEventQueue();

    expect(composer.value.text, 'secret revealed');
  });

  test('onRestoreDraft runs the interceptors in reverse order', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('draft'));
    final composer = _composer(
      channel,
      interceptors: [_appendingOnRestore(' a'), _appendingOnRestore(' b')],
    );
    await pumpEventQueue();

    expect(composer.value.text, 'draft b a');
  });

  test('onRestoreDraft sees the quote the draft was saved with', () async {
    final quoted = sentMessage(id: 'quoted');
    final draft = Draft(
      channelCid: 'messaging:test',
      createdAt: DateTime(2026),
      message: DraftMessage(text: 'reply'),
      quotedMessage: quoted,
    );
    final channel = FakeChannel()..saveDraftElsewhere(draft);
    Message? given;
    _composer(
      channel,
      interceptors: [HookInterceptor(restoreDraft: (details) => given = details.message)],
    );
    await pumpEventQueue();

    expect(given?.quotedMessage?.id, 'quoted');
  });

  test('a throw from onRestoreDraft leaves the composer empty', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('secret'));
    final composer = _composer(
      channel,
      interceptors: [HookInterceptor(restoreDraft: (_) => throw StateError('no key'))],
    );
    await pumpEventQueue();

    expect(composer.value.text, isEmpty);
  });

  test('onStartEdit changes the message being edited', () async {
    final composer = _composer(
      FakeChannel(),
      interceptors: [
        HookInterceptor(startEdit: (details) => details.message.copyWith(text: 'opened')),
      ],
    );

    composer.edit(sentMessage(text: 'sealed'));
    await pumpEventQueue();

    expect((composer.isEditing, composer.value.text), (true, 'opened'));
  });

  test('onStartEdit runs the interceptors in reverse order', () async {
    final composer = _composer(
      FakeChannel(),
      interceptors: [_appendingOnStartEdit(' a'), _appendingOnStartEdit(' b')],
    );

    composer.edit(sentMessage(text: 'sealed'));
    await pumpEventQueue();

    expect(composer.value.text, 'sealed b a');
  });

  test('an edit shows at once, before onStartEdit returns', () async {
    final opening = Completer<void>();
    final composer = _composer(
      FakeChannel(),
      interceptors: [
        HookInterceptor(
          startEdit: (details) async {
            await opening.future;
            return details.message;
          },
        ),
      ],
    );

    composer.edit(sentMessage(text: 'sealed'));

    expect((composer.isEditing, composer.value.text), (true, ''));
    opening.complete();
  });

  test('a throw from onStartEdit cancels the edit', () async {
    final composer = _composer(
      FakeChannel(),
      text: 'my draft',
      interceptors: [HookInterceptor(startEdit: (_) => throw StateError('no key'))],
    );

    composer.edit(sentMessage());
    await pumpEventQueue();

    expect((composer.isEditing, composer.value.text), (false, 'my draft'));
  });

  test('a later edit wins over one whose onStartEdit is still running', () async {
    final first = Completer<void>();
    final composer = _composer(
      FakeChannel(),
      interceptors: [
        HookInterceptor(
          startEdit: (details) async {
            if (details.message.id == 'first') await first.future;
            return details.message;
          },
        ),
      ],
    );

    composer.edit(sentMessage(id: 'first', text: 'one'));
    composer.edit(sentMessage(id: 'second', text: 'two'));
    await pumpEventQueue();
    first.complete();
    await pumpEventQueue();

    expect((composer.value.messageBeingEdited?.id, composer.value.text), ('second', 'two'));
  });

  test('a cancel wins over an edit whose onStartEdit is still running', () async {
    final opening = Completer<void>();
    final composer = _composer(
      FakeChannel(),
      interceptors: [
        HookInterceptor(
          startEdit: (details) async {
            await opening.future;
            return details.message;
          },
        ),
      ],
    );

    composer.edit(sentMessage());
    composer.cancelEdit();
    opening.complete();
    await pumpEventQueue();

    expect(composer.isEditing, isFalse);
  });

  test('onStartEdit opens the update of the message being edited before it replaces it', () async {
    final channel = FakeChannel();
    final composer = _composer(
      channel,
      interceptors: [
        HookInterceptor(startEdit: (details) => details.message.copyWith(text: 'opened')),
      ],
    );
    final edited = sentMessage(text: 'sealed');
    composer.edit(edited);
    await pumpEventQueue();

    channel.emit(
      Event(
        type: EventType.messageUpdated,
        message: edited.copyWith(text: 'sealed again'),
      ),
    );
    await pumpEventQueue();

    expect(composer.value.messageBeingEdited?.text, 'opened');
  });

  test('onSendResult is told a location that failed to send with its channel and sharer', () async {
    final channel = FakeChannel()..sendError = const StreamNetworkException(message: 'offline');
    MessageComposerSendResult? told;
    final composer = _composer(
      channel,
      interceptors: [HookInterceptor(sendResult: (details) => told = details.result)],
    )..shareLocation(const LocationCoordinate(latitude: 1, longitude: 2));

    await composer.sendMessage();

    final location = (told! as SendFailedButQueued).message.sharedLocation;
    expect((location?.channelCid, location?.userId), (channel.cid, signedInUser.id));
  });

  test('a send while an edit opens is refused', () async {
    final channel = FakeChannel();
    final opening = Completer<void>();
    final composer = _composer(
      channel,
      interceptors: [
        HookInterceptor(
          startEdit: (details) async {
            await opening.future;
            return details.message;
          },
        ),
      ],
    );
    final photo = Attachment(type: AttachmentType.image, imageUrl: 'https://getstream.io/photo.png');
    composer.edit(sentMessage(text: 'sealed').copyWith(attachments: [photo]));

    final result = await composer.sendMessage();

    expect(result, const SendBlocked(SendBlockedReason.unavailable));
    expect(channel.updated, isEmpty);
  });

  test('an update arriving while an edit opens is the one edited', () async {
    final channel = FakeChannel();
    final opening = {'v0': Completer<void>(), 'v1': Completer<void>()};
    final composer = _composer(
      channel,
      interceptors: [
        HookInterceptor(
          startEdit: (details) async {
            await opening[details.message.text]!.future;
            return details.message;
          },
        ),
      ],
    );
    final edited = sentMessage(text: 'v0');
    composer.edit(edited);
    channel.emit(
      Event(
        type: EventType.messageUpdated,
        message: edited.copyWith(text: 'v1'),
      ),
    );
    await pumpEventQueue();

    opening['v1']!.complete();
    await pumpEventQueue();
    opening['v0']!.complete();
    await pumpEventQueue();

    expect((composer.value.text, composer.value.messageBeingEdited?.text), ('v1', 'v1'));
  });

  test('two updates opened out of order leave the newer one', () async {
    final channel = FakeChannel();
    final opening = {'v0': Completer<void>()..complete(), 'v1': Completer<void>(), 'v2': Completer<void>()};
    final composer = _composer(
      channel,
      interceptors: [
        HookInterceptor(
          startEdit: (details) async {
            await opening[details.message.text]!.future;
            return details.message;
          },
        ),
      ],
    );
    final edited = sentMessage(text: 'v0');
    composer.edit(edited);
    await pumpEventQueue();
    channel
      ..emit(
        Event(
          type: EventType.messageUpdated,
          message: edited.copyWith(text: 'v1'),
        ),
      )
      ..emit(
        Event(
          type: EventType.messageUpdated,
          message: edited.copyWith(text: 'v2'),
        ),
      );
    await pumpEventQueue();

    opening['v2']!.complete();
    await pumpEventQueue();
    opening['v1']!.complete();
    await pumpEventQueue();

    expect(composer.value.messageBeingEdited?.text, 'v2');
  });

  test('a throw from onStartEdit on an update keeps the edit', () async {
    final channel = FakeChannel();
    final composer = _composer(
      channel,
      interceptors: [
        HookInterceptor(
          startEdit: (details) {
            if (details.message.text == 'sealed again') throw StateError('no key');
            return details.message.copyWith(text: 'opened');
          },
        ),
      ],
    );
    final edited = sentMessage(text: 'sealed');
    composer.edit(edited);
    await pumpEventQueue();

    channel.emit(
      Event(
        type: EventType.messageUpdated,
        message: edited.copyWith(text: 'sealed again'),
      ),
    );
    await pumpEventQueue();

    expect((composer.isEditing, composer.value.messageBeingEdited?.text), (true, 'opened'));
  });
}

StreamMessageComposerController _composer(
  FakeChannel channel, {
  String text = '',
  List<StreamMessageComposerInterceptor> interceptors = const [],
}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    config: StreamMessageComposerConfig(interceptors: interceptors),
    value: MessageComposerValue(text: text),
  );
  addTearDown(composer.dispose);
  return composer;
}

// Appends [suffix] to the text of each message it sends.
HookInterceptor _appendingOnSend(String suffix) {
  return HookInterceptor(
    send: (details) => details.message.copyWith(text: '${details.message.text}$suffix'),
  );
}

// Appends [suffix] to the text of each draft it saves.
HookInterceptor _appendingOnSave(String suffix) {
  return HookInterceptor(
    saveDraft: (details) => details.message.copyWith(text: '${details.message.text}$suffix'),
  );
}

// Appends [suffix] to the text of each draft it restores.
HookInterceptor _appendingOnRestore(String suffix) {
  return HookInterceptor(
    restoreDraft: (details) => details.message.copyWith(text: '${details.message.text}$suffix'),
  );
}

// Appends [suffix] to the text of each message opened for editing.
HookInterceptor _appendingOnStartEdit(String suffix) {
  return HookInterceptor(
    startEdit: (details) => details.message.copyWith(text: '${details.message.text}$suffix'),
  );
}
