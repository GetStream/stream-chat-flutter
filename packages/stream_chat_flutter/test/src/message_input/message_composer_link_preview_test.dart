import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:stream_core_flutter/chat.dart' as core;

import 'message_composer_harness.dart';

void main() {
  const link = 'https://getstream.io/logo.png';

  testWidgets('StreamMessageComposer keeps its input focused when the link preview is dismissed', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final controller = composerController(channel: channel);
    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );
    await tester.enterText(find.byType(EditableText), 'see $link');
    controller.setLinkPreview(Attachment(ogScrapeUrl: link, title: 'Stream'));
    await tester.pump();

    final preview = find.byType(core.StreamMessageComposerLinkPreviewAttachment);
    tester.widget<core.StreamMessageComposerLinkPreviewAttachment>(preview).props.onRemovePressed!();
    await tester.pump();

    expect(controller.value.linkPreview, isNull);
    expect(tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus, isTrue);
    // Lets the link preview check waiting on the link run out.
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a link to an image is previewed once, with its URL as the caption', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final controller = composerController(channel: channel)
      ..text = 'see $link'
      ..setLinkPreview(Attachment(type: AttachmentType.image, ogScrapeUrl: link, imageUrl: link));

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );

    final preview = find.byType(core.StreamMessageComposerLinkPreviewAttachment);
    expect(preview, findsOneWidget);
    expect(find.descendant(of: preview, matching: find.text(link)), findsOneWidget);
    // Lets the link preview check waiting on the link run out.
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('the link preview of an edited message is shown once, apart from its attachments', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final controller = composerController(channel: channel);
    final sent = Message(
      id: 'sent',
      text: 'see $link',
      user: User(id: 'user-id'),
      createdAt: DateTime(2026),
      attachments: [Attachment(type: AttachmentType.image, ogScrapeUrl: link, imageUrl: link)],
    );
    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );

    controller.edit(sent);
    await tester.pump();

    expect(find.byType(core.StreamMessageComposerLinkPreviewAttachment), findsOneWidget);
    expect(find.byType(StreamMessageComposerAttachmentList), findsNothing);
    // Lets the link preview check waiting on the link run out.
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('the also-send-to-channel checkbox is disabled while slow mode holds the reply', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel(
      capabilities: const [ChannelCapability.sendMessage, ChannelCapability.sendReply],
    );
    when(channel.getRemainingCooldown).thenReturn(10);
    final controller = StreamMessageComposerController(channel: channel, parentId: 'parent-1');

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );

    await tester.tap(find.text('Also send in Channel'));
    await tester.pump();

    expect(controller.alsoSendToChannel, isFalse);
    await tester.pumpWidget(const SizedBox());
    controller.dispose();
  });
}
