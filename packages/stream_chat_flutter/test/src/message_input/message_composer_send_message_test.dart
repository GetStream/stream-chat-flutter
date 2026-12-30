import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';
import 'message_composer_harness.dart';

void main() {
  for (final voiceRecording in [false, true]) {
    testWidgets(
      'explains a moderation command typed while quoting on send '
      '(voice recording ${voiceRecording ? 'on' : 'off'})',
      (tester) async {
        useFakeRecordPlatform();
        final channel = composerChannel();
        final ban = Command(name: 'ban', set: CommandSet.moderation);
        when(() => channel.config).thenReturn(ChannelConfig(commands: [ban]));
        final controller = composerController(channel: channel)
          ..quote(Message(id: 'quoted-id', text: 'Earlier'))
          ..text = '/ban @ava spam';

        await pumpComposer(
          tester,
          channel: channel,
          composer: StreamMessageComposer(controller: controller, enableVoiceRecording: voiceRecording),
        );
        await tester.tap(find.byKey(const ValueKey('send_key')));
        await tester.pump();

        expect(find.text(DefaultTranslations.instance.commandUnavailableWhileQuotingError), findsOneWidget);
        expect((controller.text, controller.value.quotedMessage?.id), ('/ban @ava spam', 'quoted-id'));
        verifyNever(() => channel.sendMessage(any()));
      },
    );
  }

  testWidgets("explains links the channel doesn't allow on send", (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel(capabilities: const [ChannelCapability.sendMessage]);
    final controller = composerController(channel: channel)..text = 'See https://getstream.io';

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pumpAndSettle();

    expect(find.text(DefaultTranslations.instance.linkDisabledDetails), findsOneWidget);
    expect(controller.text, 'See https://getstream.io');
  });

  testWidgets("explains files the channel doesn't allow on send", (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel(capabilities: const [ChannelCapability.sendMessage]);
    final controller = composerController(channel: channel);
    final file = Attachment(
      type: AttachmentType.file,
      file: AttachmentFile(path: 'report.pdf', size: 1),
    );
    controller.value = controller.value.copyWith(attachments: [file]);

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    expect(find.text(DefaultTranslations.instance.attachmentUploadNotAllowedError), findsOneWidget);
  });

  testWidgets("explains a message the controller's validator refuses on send", (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final controller = StreamMessageComposerController(
      channel: channel,
      config: StreamMessageComposerConfig(validator: (_) => SendBlockedReason.invalid),
    )..text = 'Hello';
    addTearDown(controller.dispose);

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    expect(find.text(DefaultTranslations.instance.genericErrorText), findsOneWidget);
    verifyNever(() => channel.sendMessage(any()));
  });

  testWidgets('explains an edit that a frozen channel blocks on save', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    when(() => channel.frozen).thenReturn(true);
    final edited = Message(id: 'message-id', text: 'Hello', createdAt: DateTime.utc(2026, 10, 29));
    final controller = composerController(channel: channel)..edit(edited);

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    expect(find.text(DefaultTranslations.instance.genericErrorText), findsOneWidget);
    verifyNever(() => channel.updateMessage(any()));
  });

  testWidgets('passes an edit that a frozen channel blocks to onError', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    when(() => channel.frozen).thenReturn(true);
    final edited = Message(id: 'message-id', text: 'Hello', createdAt: DateTime.utc(2026, 10, 29));
    final controller = composerController(channel: channel)..edit(edited);
    final errors = <Object>[];

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        controller: controller,
        enableVoiceRecording: false,
        onError: (error, _) => errors.add(error),
      ),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    final [error] = errors;
    expect((error as SendBlockedError).reason, SendBlockedReason.frozen);
    expect(find.byType(StreamSnackbar), findsNothing);
  });

  testWidgets('explains a send blocked because the user is banned', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final channelState = channel.state! as MockChannelState;
    when(() => channelState.currentUserMember).thenReturn(Member(userId: 'user-id', banned: true));
    final controller = composerController(channel: channel)..text = 'Hello';

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    expect(find.text(DefaultTranslations.instance.sendMessagePermissionError), findsOneWidget);
    expect(controller.text, 'Hello');
    verifyNever(() => channel.sendMessage(any()));
  });

  for (final withOnError in [true, false]) {
    testWidgets(
      'keeps the message when the channel fails to reload before sending '
      '(onError ${withOnError ? 'set' : 'unset'})',
      (tester) async {
        useFakeRecordPlatform();
        const offline = StreamNetworkException(message: 'offline');
        final channel = composerChannel();
        final controller = composerController(channel: channel);
        final errors = <Object>[];

        await pumpComposer(
          tester,
          channel: channel,
          composer: StreamMessageComposer(
            controller: controller,
            enableVoiceRecording: false,
            onError: withOnError ? (error, _) => errors.add(error) : null,
          ),
        );
        // The channel falls behind, and reloading it fails.
        final channelState = channel.state! as MockChannelState;
        when(() => channelState.isUpToDate).thenReturn(false);
        registerFallbackValue(const PaginationParams());
        when(
          () => channel.query(
            preferOffline: any(named: 'preferOffline'),
            messagesPagination: any(named: 'messagesPagination'),
          ),
        ).thenThrow(offline);
        await tester.enterText(find.byType(EditableText), 'Hello');
        await tester.pump();
        await tester.tap(find.byKey(const ValueKey('send_key')));
        await tester.pump();

        if (withOnError) {
          expect(errors, [offline]);
        } else {
          expect(find.text(DefaultTranslations.instance.genericErrorText), findsOneWidget);
        }
        expect(controller.text, 'Hello');
        verifyNever(() => channel.sendMessage(any()));
      },
    );
  }

  testWidgets("doesn't report a sent message after the composer is gone", (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final response = Completer<SendMessageResponse>();
    when(() => channel.sendMessage(any())).thenAnswer((_) => response.future);
    final controller = composerController(channel: channel)..text = 'Hello';
    MessageSentDetails? sent;
    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        controller: controller,
        enableVoiceRecording: false,
        onMessageSent: (context, details) => sent = details,
      ),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    await tester.pumpWidget(const SizedBox());
    response.complete(SendMessageResponse()..message = Message(text: 'Hello'));
    await tester.pump();

    expect(sent, isNull);
  });

  testWidgets('reports a send that fails after the composer is gone to onError', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final response = Completer<SendMessageResponse>();
    when(() => channel.sendMessage(any())).thenAnswer((_) => response.future);
    final controller = composerController(channel: channel)..text = 'Hello';
    final errors = <Object>[];
    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        controller: controller,
        enableVoiceRecording: false,
        onError: (error, _) => errors.add(error),
      ),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    await tester.pumpWidget(const SizedBox());
    const error = StreamNetworkException(message: 'offline');
    response.completeError(error);
    await tester.pump();

    expect(errors, [error]);
  });

  testWidgets('reports a sent message to onMessageSent', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final controller = composerController(channel: channel)..text = 'Hello';
    MessageSentDetails? sent;

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        controller: controller,
        enableVoiceRecording: false,
        onMessageSent: (context, details) => sent = details,
      ),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    expect(sent?.result.message.text, 'Hello');
  });

  testWidgets("doesn't report a failed send to onMessageSent", (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    when(() => channel.sendMessage(any())).thenThrow(const StreamNetworkException(message: 'offline'));
    final controller = composerController(channel: channel)..text = 'Hello';
    MessageSentDetails? sent;

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        controller: controller,
        enableVoiceRecording: false,
        onMessageSent: (context, details) => sent = details,
        onError: (_, _) {},
      ),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    expect(sent, isNull);
  });

  testWidgets('keeps focus after a message is sent by default', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        controller: composerController(channel: channel),
        enableVoiceRecording: false,
      ),
    );
    await tester.enterText(find.byType(EditableText), 'Hello');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    verify(() => channel.sendMessage(any())).called(1);
    expect(tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus, isTrue);
  });

  testWidgets('releases focus after a picked command is sent by default', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final giphy = Command(name: 'giphy');
    when(() => channel.config).thenReturn(ChannelConfig(commands: [giphy]));
    final controller = composerController(channel: channel);

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );
    controller.setCommand(giphy);
    await tester.enterText(find.byType(EditableText), 'cats');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pumpAndSettle();

    verify(() => channel.sendMessage(any())).called(1);
    expect(tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus, isFalse);
  });

  testWidgets('releases focus after a message is sent with FocusAfterSend.release', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        controller: composerController(channel: channel),
        enableVoiceRecording: false,
        focusAfterSend: FocusAfterSend.release,
      ),
    );
    await tester.enterText(find.byType(EditableText), 'Hello');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pumpAndSettle();

    expect(tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus, isFalse);
  });

  testWidgets('uses the app-wide composer config', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();

    await pumpComposer(
      tester,
      channel: channel,
      configData: StreamChatConfigurationData(
        messageComposer: StreamMessageComposerConfig(validator: (_) => SendBlockedReason.invalid),
      ),
      composer: StreamMessageComposer(enableVoiceRecording: false),
    );
    await tester.enterText(find.byType(EditableText), 'Hello');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    verifyNever(() => channel.sendMessage(any()));
  });

  testWidgets('calls onSendPressed in place of sending', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final controller = composerController(channel: channel)..text = 'Hello';
    var pressed = 0;

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        controller: controller,
        enableVoiceRecording: false,
        onSendPressed: () => pressed++,
      ),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    expect(pressed, 1);
    expect(controller.text, 'Hello');
    verifyNever(() => channel.sendMessage(any()));
  });

  testWidgets('calls onSendPressed in place of sending when Enter is pressed', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final controller = composerController(channel: channel);
    var pressed = 0;

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        controller: controller,
        enableVoiceRecording: false,
        sendMessageKeyPredicate: (_, event) => event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.enter,
        onSendPressed: () => pressed++,
      ),
    );
    await tester.enterText(find.byType(EditableText), 'Hello');
    await tester.sendKeyDownEvent(LogicalKeyboardKey.enter);
    await tester.pump();

    expect(pressed, 1);
    expect(controller.text, 'Hello');
    verifyNever(() => channel.sendMessage(any()));
  });

  testWidgets("calls onSendPressed for a message that can't be sent, without explaining it", (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final controller = StreamMessageComposerController(
      channel: channel,
      config: StreamMessageComposerConfig(validator: (_) => SendBlockedReason.invalid),
    )..text = 'Hello';
    addTearDown(controller.dispose);
    var pressed = 0;

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        controller: controller,
        enableVoiceRecording: false,
        onSendPressed: () => pressed++,
      ),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    expect(pressed, 1);
    expect(find.byType(StreamSnackbar), findsNothing);
  });

  testWidgets('sends with the controller without onSendPressed', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final controller = composerController(channel: channel)..text = 'Hello';

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    final [message] = verify(() => channel.sendMessage(captureAny())).captured;
    expect((message as Message).text, 'Hello');
  });

  testWidgets("sends with its own controller once the app's controller is removed", (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final appController = composerController(channel: channel);
    final passedController = ValueNotifier<StreamMessageComposerController?>(appController);
    addTearDown(passedController.dispose);

    await pumpComposer(
      tester,
      channel: channel,
      composer: ValueListenableBuilder(
        valueListenable: passedController,
        builder: (context, controller, _) => StreamMessageComposer(
          controller: controller,
          enableVoiceRecording: false,
        ),
      ),
    );
    // The same composer, now with a controller of its own.
    passedController.value = null;
    await tester.pump();
    await tester.enterText(find.byType(EditableText), 'Hello');
    appController.text = 'From the app';
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    final [message] = verify(() => channel.sendMessage(captureAny())).captured;
    expect((message as Message).text, 'Hello');
  });

  testWidgets("saves its own controller's draft when the app passes a controller", (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final passedController = ValueNotifier<StreamMessageComposerController?>(null);
    addTearDown(passedController.dispose);

    await pumpComposer(
      tester,
      channel: channel,
      composer: ValueListenableBuilder(
        valueListenable: passedController,
        builder: (context, controller, _) => StreamMessageComposer(
          controller: controller,
          enableVoiceRecording: false,
        ),
      ),
    );
    await tester.enterText(find.byType(EditableText), 'My draft');
    await tester.pump();
    passedController.value = composerController(channel: channel);
    await tester.pump();

    final [saved] = verify(() => channel.createDraft(captureAny())).captured;
    expect((saved as DraftMessage).text, 'My draft');
  });

  testWidgets("saves the old channel's draft and sends to the new one when its channel changes", (tester) async {
    useFakeRecordPlatform();
    final first = composerChannel();
    final second = composerChannel();
    final channel = ValueNotifier<Channel>(first);
    addTearDown(channel.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: StreamChat(
          client: first.client,
          child: ValueListenableBuilder(
            valueListenable: channel,
            builder: (context, channel, _) => StreamChannel(
              channel: channel,
              showLoading: false,
              child: Scaffold(body: StreamMessageComposer(enableVoiceRecording: false)),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final composer = tester.state(find.byType(DefaultStreamMessageComposer));
    await tester.enterText(find.byType(EditableText), 'My draft');
    await tester.pump();

    channel.value = second;
    await tester.pumpAndSettle();
    expect(tester.state(find.byType(DefaultStreamMessageComposer)), same(composer));
    final [saved] = verify(() => first.createDraft(captureAny())).captured;
    expect((saved as DraftMessage).text, 'My draft');

    await tester.enterText(find.byType(EditableText), 'Hello');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    final [message] = verify(() => second.sendMessage(captureAny())).captured;
    expect((message as Message).text, 'Hello');
    verifyNever(() => first.sendMessage(any()));
  });

  testWidgets("sends to the new channel once its own controller replaces the app's", (tester) async {
    useFakeRecordPlatform();
    final first = composerChannel();
    final second = composerChannel();
    final channel = ValueNotifier<Channel>(first);
    addTearDown(channel.dispose);
    final passedController = ValueNotifier<StreamMessageComposerController?>(composerController(channel: first));
    addTearDown(passedController.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: StreamChat(
          client: first.client,
          child: ValueListenableBuilder(
            valueListenable: channel,
            builder: (context, channel, _) => StreamChannel(
              channel: channel,
              showLoading: false,
              child: Scaffold(
                body: ValueListenableBuilder(
                  valueListenable: passedController,
                  builder: (context, controller, _) => StreamMessageComposer(
                    controller: controller,
                    enableVoiceRecording: false,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    // The same composer, now with a controller of its own, then a new channel.
    passedController.value = null;
    await tester.pump();
    channel.value = second;
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(EditableText), 'Hello');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    final [message] = verify(() => second.sendMessage(captureAny())).captured;
    expect((message as Message).text, 'Hello');
    verifyNever(() => first.sendMessage(any()));
  });

  testWidgets("doesn't offer the long press to a custom trailing while a message is edited", (tester) async {
    useFakeRecordPlatform();
    final channel = schedulingChannel();
    final edited = Message(id: 'message-id', text: 'Hello', createdAt: DateTime.utc(2026, 10, 29));
    final controller = composerController(channel: channel)..edit(edited);
    final longPresses = <VoidCallback?>[];

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
      componentBuilders: StreamComponentBuilders(
        extensions: streamChatComponentBuilders(
          messageComposerInputTrailing: (_, props) {
            longPresses.add(props.onSendLongPress);
            return const SizedBox();
          },
        ),
      ),
    );

    expect(longPresses, isNotEmpty);
    expect(longPresses.last, isNull);
  });
}
