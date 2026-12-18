// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';

void main() {
  group('when more is written while a command is sent', () {
    // Sends 'cats' with giphy, then writes 'cats and dogs' while it waits.
    Future<(FakeChannel, StreamMessageComposerController)> sendWhileWriting() async {
      final channel = FakeChannel();
      final gate = Completer<void>();
      channel.sendGate = gate;
      final composer = _composer(channel)..setCommand(Command(name: 'giphy'));
      composer.textEditingController.text = 'cats';
      final sending = composer.sendMessage();

      composer.textEditingController.text = 'cats and dogs';
      gate.complete();
      await sending;
      return (channel, composer);
    }

    test('the command goes with the message sent', () async {
      final (channel, _) = await sendWhileWriting();

      expect(channel.sent.single.message.command, 'giphy');
    });

    test('what is written stays in the composer', () async {
      final (_, composer) = await sendWhileWriting();

      expect(composer.value.text, 'cats and dogs');
    });

    test('what is written has no command', () async {
      final (_, composer) = await sendWhileWriting();

      expect(composer.value.command, isNull);
    });
  });

  test('a quote updated while a send waits is not kept once the message is sent', () async {
    final channel = FakeChannel();
    final gate = Completer<void>();
    channel.sendGate = gate;
    final quoted = sentMessage(id: 'quoted', text: 'before');
    final composer = _composer(channel, text: 'hi')..quote(quoted);
    final sending = composer.sendMessage();

    composer.textEditingController.text = 'hi there';
    channel.emit(
      Event(
        type: EventType.messageUpdated,
        message: quoted.copyWith(text: 'after'),
      ),
    );
    await pumpEventQueue();
    gate.complete();
    await sending;

    expect(composer.value.quotedMessage, isNull);
  });

  group('when more is written while a send waits', () {
    // Sends 'hi' with an image, then writes 'hi there' while it waits.
    Future<(FakeChannel, StreamMessageComposerController)> sendWhileWriting() async {
      final channel = FakeChannel();
      final gate = Completer<void>();
      channel.sendGate = gate;
      final composer = _composer(channel, text: 'hi');
      await composer.addAttachments([Attachment(type: AttachmentType.image)]);
      final sending = composer.sendMessage();

      composer.textEditingController.text = 'hi there';
      gate.complete();
      await sending;
      return (channel, composer);
    }

    test('what is written stays in the composer', () async {
      final (_, composer) = await sendWhileWriting();

      expect(composer.value.text, 'hi there');
    });

    test('what is written has none of the attachments sent', () async {
      final (_, composer) = await sendWhileWriting();

      expect(composer.value.attachments, isEmpty);
    });

    test('what is written gets an id of its own', () async {
      final (channel, composer) = await sendWhileWriting();

      expect(composer.value.id, isNot(channel.sent.single.message.id));
    });
  });

  test('sendMessage sends the text', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hello');

    await composer.sendMessage();

    expect(channel.sent.single.message.text, 'hello');
  });

  test('sendMessage returns the sent message', () async {
    final composer = _composer(FakeChannel(), text: 'hello');

    final result = await composer.sendMessage();

    expect(result, isA<SendSucceeded>().having((it) => it.message.text, 'text', 'hello'));
  });

  test('sendMessage empties the composer', () async {
    final composer = _composer(FakeChannel(), text: 'hello');

    await composer.sendMessage();

    expect(composer.value.text, isEmpty);
  });

  test('sendMessage of an empty message is blocked and sends nothing', () async {
    final channel = FakeChannel();
    final composer = _composer(channel);

    final result = await composer.sendMessage();

    expect(result, const SendBlocked(SendBlockedReason.empty));
    expect(channel.sent, isEmpty);
  });

  test('sendMessage of whitespace only is blocked', () async {
    final composer = _composer(FakeChannel(), text: '   ');

    final result = await composer.sendMessage();

    expect(result, const SendBlocked(SendBlockedReason.empty));
  });

  test('sendMessage sends with a push notification by default', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hi');

    await composer.sendMessage();

    expect(channel.sent.single.skipPush, isFalse);
  });

  test('sendMessage with skipPush sends without a push notification', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hi');

    await composer.sendMessage(skipPush: true);

    expect(channel.sent.single.skipPush, isTrue);
  });

  test('a failed send is not logged', () async {
    final records = <StreamLogRecord>[];
    StreamLogger.handler = StreamLogHandler.from(records.add);
    StreamLogger.priority = StreamLogPriority.verbose;
    addTearDown(StreamLogger.reset);
    final channel = FakeChannel()..sendError = StateError('rejected');
    final composer = StreamMessageComposerController(
      channel: channel,
      value: const MessageComposerValue(text: 'hi'),
    );
    addTearDown(composer.dispose);

    await composer.sendMessage();
    await pumpEventQueue();

    expect(records.where((it) => it.tag.startsWith('SCh:Composer')), isEmpty);
  });

  test('sendMessage that fails returns the failure', () async {
    final error = StateError('rejected');
    final channel = FakeChannel()..sendError = error;
    final composer = _composer(channel, text: 'hi');

    final result = await composer.sendMessage();

    expect(
      result,
      isA<SendFailed>().having(
        (it) => it.error,
        'error',
        isA<StreamClientException>().having((it) => it.cause, 'cause', same(error)),
      ),
    );
  });

  test('sendMessage called twice before the composer is emptied sends once', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'once');

    await Future.wait([composer.sendMessage(), composer.sendMessage()]);

    expect(channel.sent, hasLength(1));
  });

  test('sendMessage of new text goes out while an earlier send is still being delivered', () async {
    final channel = FakeChannel()..sendGate = Completer<void>();
    final composer = _composer(channel, text: 'first');
    final first = composer.sendMessage();
    await pumpEventQueue();

    composer.textEditingController.text = 'second';
    final second = composer.sendMessage();
    channel.sendGate!.complete();
    await Future.wait([first, second]);

    expect(channel.sent.map((it) => it.message.text), ['first', 'second']);
  });

  test('sendMessage in a thread sends to the thread', () async {
    final channel = FakeChannel();
    final composer = _composer(
      channel,
      parentId: 'parent',
      text: 'reply',
    );

    await composer.sendMessage();

    expect(channel.sent.single.message.parentId, 'parent');
  });

  test('sendMessage in a thread also shows the reply in the channel when asked', () async {
    final channel = FakeChannel();
    final composer = _composer(
      channel,
      parentId: 'parent',
      text: 'reply',
    )..alsoSendToChannel = true;

    await composer.sendMessage();

    expect(channel.sent.single.message.showInChannel, isTrue);
  });

  test('sendMessage resets alsoSendToChannel for the next reply', () async {
    final composer = _composer(
      FakeChannel(),
      parentId: 'parent',
      text: 'reply',
    )..alsoSendToChannel = true;

    await composer.sendMessage();

    expect(composer.alsoSendToChannel, isFalse);
  });

  test('sendMessage sends the custom fields of the value', () async {
    final channel = FakeChannel();
    final composer = _composer(
      channel,
      text: 'hi',
      value: const MessageComposerValue(custom: {'priority': 'high'}),
    );

    await composer.sendMessage();

    expect(channel.sent.single.message.custom['priority'], 'high');
  });

  test('sendMessage of a reply sends the quote', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'yes')..quote(sentMessage(id: 'quoted'));

    await composer.sendMessage();

    expect(channel.sent.single.message.quotedMessageId, 'quoted');
  });

  test('sendMessage of a reply clears the quote afterwards', () async {
    final composer = _composer(FakeChannel(), text: 'yes')..quote(sentMessage());

    await composer.sendMessage();

    expect(composer.value.quotedMessage, isNull);
  });

  test('custom fields set while a send waits stay with the text typed meanwhile', () async {
    final gate = Completer<void>();
    final channel = FakeChannel()..sendGate = gate;
    final composer = _composer(
      channel,
      text: 'hi',
    );
    final sending = composer.sendMessage();

    composer.value = composer.value.copyWith(text: 'next', custom: {'mood': 'happy'});
    gate.complete();
    await sending;

    expect(composer.value.text, 'next');
    expect(composer.value.custom, {'mood': 'happy'});
  });

  test('erasing the text while a send waits leaves none of its custom fields', () async {
    final gate = Completer<void>();
    final channel = FakeChannel()..sendGate = gate;
    final composer = _composer(
      channel,
      value: const MessageComposerValue(text: 'first', custom: {'tag': 'first only'}),
    );
    final sending = composer.sendMessage();

    composer.textEditingController.text = '';
    gate.complete();
    await sending;

    expect(composer.value.custom, isEmpty);
  });

  test('a send empties the composer before it reaches the channel', () async {
    final gate = Completer<void>();
    final channel = FakeChannel()..sendGate = gate;
    final composer = _composer(channel, text: 'hi');

    final sending = composer.sendMessage();
    await pumpEventQueue();

    expect(composer.value.text, isEmpty);
    gate.complete();
    await sending;
  });

  test('a send whose channel cannot be created puts the message back', () async {
    final channel = FakeChannel(created: false)..watchError = StateError('offline');
    final composer = _composer(channel, text: 'first message');

    expect(await composer.sendMessage(), isA<SendFailed>());

    expect(composer.value.text, 'first message');
  });

  test('a send whose channel cannot be created keeps what is written meanwhile', () async {
    final channel = FakeChannel(created: false)..watchError = StateError('offline');
    final composer = _composer(channel, text: 'first message');

    final sent = composer.sendMessage();
    composer.text = 'second thought';
    await sent;

    expect(composer.value.text, 'second thought');
  });

  test('a send that succeeds on a channel disposed meanwhile is not put back', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'first message');

    final sent = composer.sendMessage();
    channel.dispose();
    await sent;

    expect(composer.value.text, isEmpty);
  });

  test('a scheduled message whose channel cannot be created is put back', () async {
    final channel = FakeChannel(created: false)..watchError = StateError('offline');
    final composer = _composer(channel, text: 'good morning');

    await composer.scheduleMessage(scheduledAt: DateTime.now().add(const Duration(days: 1)));

    expect(composer.value.text, 'good morning');
  });

  group('a typed command', () {
    final ban = Command(name: 'ban', set: CommandSet.moderation);
    final giphy = Command(name: 'giphy');

    test('sendMessage refuses a moderation command typed while quoting', () async {
      final channel = FakeChannel(commands: [ban]);
      final composer = _composer(channel, text: '/ban @ava spam')..quote(sentMessage(id: 'quoted'));

      final result = await composer.sendMessage();

      expect(result, const SendBlocked(SendBlockedReason.commandNotAllowed));
      expect(channel.sent, isEmpty);
    });

    test('sendMessage refuses a moderation command typed before a new line while quoting', () async {
      final channel = FakeChannel(commands: [ban]);
      final composer = _composer(channel, text: '/ban\n@ava spam')..quote(sentMessage(id: 'quoted'));

      final result = await composer.sendMessage();

      expect(result, const SendBlocked(SendBlockedReason.commandNotAllowed));
    });

    test('a refused typed command keeps the text and the quote', () async {
      final composer = _composer(FakeChannel(commands: [ban]), text: '/ban @ava spam')
        ..quote(sentMessage(id: 'quoted'));

      await composer.sendMessage();

      expect(composer.text, '/ban @ava spam');
      expect(composer.value.quotedMessage?.id, 'quoted');
    });

    test('sendMessage sends a giphy command typed while quoting', () async {
      final channel = FakeChannel(commands: [ban, giphy]);
      final composer = _composer(channel, text: '/giphy cats')..quote(sentMessage(id: 'quoted'));

      await composer.sendMessage();

      expect(channel.sent.single.message.text, '/giphy cats');
    });

    test('sendMessage sends a moderation command typed without a quote', () async {
      final channel = FakeChannel(commands: [ban]);
      final composer = _composer(channel, text: '/ban @ava spam');

      await composer.sendMessage();

      expect(channel.sent.single.message.text, '/ban @ava spam');
    });

    test('sendMessage sends an unknown command typed while quoting', () async {
      final channel = FakeChannel(commands: [ban]);
      final composer = _composer(channel, text: '/foo bar')..quote(sentMessage(id: 'quoted'));

      await composer.sendMessage();

      expect(channel.sent.single.message.text, '/foo bar');
    });

    test('canSend is false for a moderation command typed while quoting', () {
      final composer = _composer(FakeChannel(commands: [ban]), text: '/ban @ava spam')
        ..quote(sentMessage(id: 'quoted'));

      expect(composer.canSend, isFalse);
    });
  });
}

StreamMessageComposerController _composer(
  FakeChannel channel, {
  String? parentId,
  MessageComposerValue value = const MessageComposerValue(),
  String? text,
}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    parentId: parentId,
    value: value.copyWith(text: text ?? value.text),
  );
  addTearDown(composer.dispose);
  return composer;
}
