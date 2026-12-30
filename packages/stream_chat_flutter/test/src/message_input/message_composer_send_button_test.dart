import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import 'message_composer_harness.dart';

void main() {
  testWidgets('disables send for an empty message when there is no microphone', (tester) async {
    final controller = composerController();

    await pumpTrailing(tester, controller: controller);

    expect(sendButton(tester).props.onPressed, isNull);
  });

  testWidgets('enables send for a message with text', (tester) async {
    final controller = composerController()..text = 'Hello';

    await pumpTrailing(tester, controller: controller);

    expect(sendButton(tester).props.onPressed, isNotNull);
  });

  testWidgets('enables send for a message the controller would refuse', (tester) async {
    final controller = StreamMessageComposerController(
      channel: composerChannel(),
      config: StreamMessageComposerConfig(
        validator: (_) => SendBlockedReason.invalid,
      ),
    )..text = 'Hello';
    addTearDown(controller.dispose);

    await pumpTrailing(tester, controller: controller);

    expect(sendButton(tester).props.onPressed, isNotNull);
  });

  testWidgets('shows the microphone for an empty message when there is one', (tester) async {
    final controller = composerController();

    await pumpTrailing(tester, controller: controller, withMicrophone: true);

    expect(find.byKey(const ValueKey('microphone_key')), findsOneWidget);
    expect(find.byKey(const ValueKey('send_key')), findsNothing);
  });

  testWidgets("sends what the app's own controller accepts", (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final controller = composerController(channel: channel)..text = 'Hello';

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        controller: controller,
        enableVoiceRecording: false,
      ),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    verify(() => channel.sendMessage(any())).called(1);
  });
}
