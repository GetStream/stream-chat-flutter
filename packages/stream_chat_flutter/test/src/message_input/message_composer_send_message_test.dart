import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../fakes.dart';
import 'message_composer_harness.dart';

void main() {
  testWidgets("doesn't report a send that ends after the composer is gone", (tester) async {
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

    expect(sent?.result, isA<SendSucceeded>());
  });

  testWidgets('reports a message queued to retry to onMessageSent', (tester) async {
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

    expect(sent?.result, isA<SendFailedButQueued>());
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

  testWidgets('runs the app-wide interceptors', (tester) async {
    useFakeRecordPlatform();
    final interceptor = RecordingInterceptor();
    final channel = composerChannel();

    await pumpComposer(
      tester,
      channel: channel,
      configData: StreamChatConfigurationData(
        composerConfig: StreamMessageComposerConfig(interceptors: [interceptor]),
      ),
      composer: StreamMessageComposer(enableVoiceRecording: false),
    );
    await tester.enterText(find.byType(EditableText), 'Hello');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    expect(interceptor.sentTexts, ['Hello']);
  });

  testWidgets('calls onSendMessage in place of sending', (tester) async {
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
        onSendMessage: () => pressed++,
      ),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    expect(pressed, 1);
    expect(controller.text, 'Hello');
    verifyNever(() => channel.sendMessage(any()));
  });

  testWidgets('sends with the controller without onSendMessage', (tester) async {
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
