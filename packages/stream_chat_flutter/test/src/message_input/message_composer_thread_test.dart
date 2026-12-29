import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';
import 'message_composer_harness.dart';

void main() {
  testWidgets('sends to the thread of parentId, offering to also send it to the channel', (tester) async {
    useFakeRecordPlatform();
    final channel = _threadChannel();

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(parentId: 'parent-id', enableVoiceRecording: false),
    );
    await _send(tester, 'Hello');

    expect(find.text('Also send in Channel'), findsOneWidget);
    final [message] = verify(() => channel.sendMessage(captureAny())).captured;
    expect((message as Message).parentId, 'parent-id');
  });

  testWidgets('sets up its own controller with config', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final refusing = StreamMessageComposerConfig(validator: (_) => SendBlockedReason.invalid);

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(config: refusing, enableVoiceRecording: false),
    );
    await _send(tester, 'Hello');

    expect(find.text(DefaultTranslations.instance.genericErrorText), findsOneWidget);
    verifyNever(() => channel.sendMessage(any()));
  });

  testWidgets("takes the settings config leaves out from the app's", (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final refusing = StreamMessageComposerConfig(validator: (_) => SendBlockedReason.invalid);

    await pumpComposer(
      tester,
      channel: channel,
      configData: StreamChatConfigurationData(messageComposer: refusing),
      composer: StreamMessageComposer(
        config: const StreamMessageComposerConfig(draftsEnabled: false),
        enableVoiceRecording: false,
      ),
    );
    await _send(tester, 'Hello');

    expect(find.text(DefaultTranslations.instance.genericErrorText), findsOneWidget);
    verifyNever(() => channel.sendMessage(any()));
  });

  test('takes a parentId or a config only without a controller', () {
    final controller = composerController();

    expect(() => StreamMessageComposer(controller: controller, parentId: 'parent-id'), throwsAssertionError);
    expect(
      () => StreamMessageComposer(controller: controller, config: const StreamMessageComposerConfig()),
      throwsAssertionError,
    );
  });
}

// A channel where the current user can reply in threads.
MockChannel _threadChannel() {
  return composerChannel(
    capabilities: const [ChannelCapability.sendMessage, ChannelCapability.sendReply],
  );
}

// Writes [text] in the composer and presses send.
Future<void> _send(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(EditableText), text);
  await tester.pump();
  await tester.tap(find.byKey(const ValueKey('send_key')));
  await tester.pump();
}
