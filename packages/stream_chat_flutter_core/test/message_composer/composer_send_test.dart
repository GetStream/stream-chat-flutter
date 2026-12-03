// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

void main() {
  test('what is written while onSend runs a command keeps the text without the command', () async {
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
    final composer = _composer(channel, config: config)..setCommand(Command(name: 'giphy'));
    composer.textEditingController.text = 'cats';
    final sending = composer.sendMessage();

    composer.textEditingController.text = 'cats and dogs';
    hook.complete();
    await sending;

    expect(channel.sent.single.message.command, 'giphy');
    expect((composer.value.text, composer.value.command), ('cats and dogs', null));
  });

  test('a quote updated while onSend runs is not kept once the message is sent', () async {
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
    final quoted = sentMessage(id: 'quoted', text: 'before');
    final composer = _composer(channel, config: config, text: 'hi')..quote(quoted);
    final sending = composer.sendMessage();

    composer.textEditingController.text = 'hi there';
    channel.emit(
      Event(
        type: EventType.messageUpdated,
        message: quoted.copyWith(text: 'after'),
      ),
    );
    await pumpEventQueue();
    hook.complete();
    await sending;

    expect(composer.value.quotedMessage, isNull);
  });

  test('onSend is told what each send is of', () async {
    final kinds = <MessageComposerSendKind>[];
    final config = StreamMessageComposerConfig(
      interceptors: [
        HookInterceptor(
          send: (details) {
            kinds.add(details.kind);
            return details.message;
          },
        ),
      ],
    );
    final composer = _composer(FakeChannel(), config: config, text: 'hi');

    await composer.sendMessage();
    composer.edit(sentMessage());
    await pumpEventQueue();
    composer.text = 'edited';
    await composer.sendMessage();

    expect(kinds, [MessageComposerSendKind.message, MessageComposerSendKind.edit]);
  });

  test('what is written while onSend runs stays as a new message without what was sent', () async {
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
    final composer = _composer(channel, config: config, text: 'hi');
    await composer.addAttachments([Attachment(type: AttachmentType.image)]);
    final sending = composer.sendMessage();

    composer.textEditingController.text = 'hi there';
    hook.complete();
    await sending;

    final sent = channel.sent.single.message;
    expect(composer.value.text, 'hi there');
    expect(composer.value.attachments, isEmpty);
    expect(composer.value.id, isNot(sent.id));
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

  test('sendMessage sends the message onSend returns', () async {
    final channel = FakeChannel();
    final config = StreamMessageComposerConfig(
      interceptors: [HookInterceptor(send: (details) => details.message.copyWith(text: 'encrypted'))],
    );
    final composer = _composer(channel, config: config, text: 'plain');

    await composer.sendMessage();

    expect(channel.sent.single.message.text, 'encrypted');
  });

  test('sendMessage is canceled and keeps the text when onSend returns null', () async {
    final channel = FakeChannel();
    final composer = _composer(
      channel,
      config: StreamMessageComposerConfig(interceptors: [HookInterceptor(send: (_) => null)]),
      text: 'keep',
    );

    final result = await composer.sendMessage();

    expect(result, const SendCanceled());
    expect(composer.value.text, 'keep');
  });

  test('sendMessage fails and keeps the text when onSend throws', () async {
    final config = StreamMessageComposerConfig(
      interceptors: [HookInterceptor(send: (_) => throw StateError('no key'))],
    );
    final composer = _composer(FakeChannel(), config: config, text: 'keep');

    final result = await composer.sendMessage();

    expect(result, isA<SendFailed>().having((it) => it.error, 'error', isA<StateError>()));
    expect(composer.value.text, 'keep');
  });

  test('sendMessage that fails after the composer was emptied returns the failed message', () async {
    final channel = FakeChannel()..sendError = StateError('rejected');
    final composer = _composer(channel, text: 'hi');

    final result = await composer.sendMessage();

    expect(
      result,
      isA<SendFailedButQueued>()
          .having((it) => it.message.text, 'message', 'hi')
          .having((it) => it.willRetry, 'willRetry', isFalse),
    );
    expect(composer.value.text, isEmpty);
  });

  test('sendMessage that fails for the network says the client sends it again', () async {
    final channel = FakeChannel()..sendError = const StreamNetworkException(message: 'offline');
    final composer = _composer(channel, text: 'hi');

    final result = await composer.sendMessage();

    expect(result, isA<SendFailedButQueued>().having((it) => it.willRetry, 'willRetry', isTrue));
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

  test('sendMessage keeps text typed while onSend runs', () async {
    final hook = Completer<Message?>();
    final composer = _composer(
      FakeChannel(),
      config: StreamMessageComposerConfig(interceptors: [HookInterceptor(send: (_) => hook.future)]),
      text: 'first',
    );
    final sending = composer.sendMessage();
    await pumpEventQueue();

    composer.textEditingController.text = 'typed meanwhile';
    hook.complete(Message(text: 'first'));
    await sending;

    expect(composer.value.text, 'typed meanwhile');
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

    expect(channel.sent.single.message.extraData['priority'], 'high');
  });

  test('sendMessage of a reply sends the quote', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'yes')..quote(sentMessage(id: 'quoted'));

    await composer.sendMessage();

    expect(channel.sent.single.message.quotedMessageId, 'quoted');
  });

  test('sendMessage of a reply leaves the reply afterwards', () async {
    final composer = _composer(FakeChannel(), text: 'yes')..quote(sentMessage());

    await composer.sendMessage();

    expect(composer.isEditing, isFalse);
  });

  test('custom fields set while a send waits stay with the text typed meanwhile', () async {
    final hook = Completer<void>();
    final composer = _composer(
      FakeChannel(),
      config: StreamMessageComposerConfig(
        interceptors: [
          HookInterceptor(
            send: (details) async {
              await hook.future;
              return details.message;
            },
          ),
        ],
      ),
      text: 'hi',
    );
    final sending = composer.sendMessage();

    composer.value = composer.value.copyWith(text: 'next', custom: {'mood': 'happy'});
    hook.complete();
    await sending;

    expect(composer.value.text, 'next');
    expect(composer.value.custom, {'mood': 'happy'});
  });

  test('erasing the text while a send waits leaves none of its custom fields', () async {
    final hook = Completer<void>();
    final composer = _composer(
      FakeChannel(),
      config: StreamMessageComposerConfig(
        interceptors: [
          HookInterceptor(
            send: (details) async {
              await hook.future;
              return details.message;
            },
          ),
        ],
      ),
      value: const MessageComposerValue(text: 'first', custom: {'tag': 'first only'}),
    );
    final sending = composer.sendMessage();

    composer.textEditingController.text = '';
    hook.complete();
    await sending;

    expect(composer.value.custom, isEmpty);
  });

  test('a send empties the composer before onSend runs', () async {
    late String textInHook;
    late final StreamMessageComposerController composer;
    composer = _composer(
      FakeChannel(),
      config: StreamMessageComposerConfig(
        interceptors: [
          HookInterceptor(
            send: (details) {
              textInHook = composer.value.text;
              return details.message;
            },
          ),
        ],
      ),
      text: 'hi',
    );

    await composer.sendMessage();

    expect(textInHook, isEmpty);
  });

  test('a canceled send puts the content back', () async {
    final composer = _composer(
      FakeChannel(),
      config: StreamMessageComposerConfig(interceptors: [HookInterceptor(send: (_) => null)]),
      value: MessageComposerValue(
        text: 'hi',
        mentions: [
          StreamUserMention(
            user: User(id: 'bob', name: 'Bob'),
          ),
        ],
      ),
    );

    expect(await composer.sendMessage(), const SendCanceled());

    expect(composer.value.text, 'hi');
    expect(composer.value.mentions, hasLength(1));
  });

  test('a send blocked while onSend runs puts the content back', () async {
    final channel = FakeChannel();
    final hook = Completer<void>();
    final composer = _composer(
      channel,
      config: StreamMessageComposerConfig(
        interceptors: [
          HookInterceptor(
            send: (details) async {
              await hook.future;
              return details.message;
            },
          ),
        ],
      ),
      text: 'hi',
    );
    final sending = composer.sendMessage();

    channel.changeSettings(frozen: true);
    hook.complete();

    expect(await sending, const SendBlocked(SendBlockedReason.frozen));
    expect(composer.value.text, 'hi');
  });

  test('a send that fails before reaching the channel puts the content back', () async {
    final channel = FakeChannel(created: false)..watchError = StateError('offline');
    final composer = _composer(channel, text: 'first message');

    expect(await composer.sendMessage(), isA<SendFailed>());

    expect(composer.value.text, 'first message');
  });

  test('a canceled send keeps what was typed after it, not what it took', () async {
    final hook = Completer<Message?>();
    final composer = _composer(
      FakeChannel(),
      config: StreamMessageComposerConfig(interceptors: [HookInterceptor(send: (_) => hook.future)]),
      text: 'hi',
    );
    final sending = composer.sendMessage();

    composer.textEditingController.text = 'next';
    hook.complete(null);
    await sending;

    expect(composer.value.text, 'next');
  });

  test('a canceled edit puts the edit back', () async {
    final composer = _composer(
      FakeChannel(),
      config: StreamMessageComposerConfig(interceptors: [HookInterceptor(send: (_) => null)]),
      text: 'my draft',
    )..edit(sentMessage(text: 'typo'));
    await pumpEventQueue();
    composer.textEditingController.text = 'fixed';

    await composer.sendMessage();

    expect(composer.isEditing, isTrue);
    expect(composer.value.text, 'fixed');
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
