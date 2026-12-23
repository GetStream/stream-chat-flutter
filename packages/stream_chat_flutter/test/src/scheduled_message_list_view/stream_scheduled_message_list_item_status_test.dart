import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import 'scheduled_message_list_item_harness.dart';

void main() {
  testWidgets('StreamScheduledMessageListItem shows nothing under the preview while it waits for its time', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapWithMaterialApp(StreamScheduledMessageListItem(scheduledMessage: fakeScheduledMessage())),
    );

    expect(find.byType(StreamLoadingSpinner), findsNothing);
    expect(find.text('Sending…'), findsNothing);
  });

  testWidgets('StreamScheduledMessageListItem shows nothing under the preview while an edit of it is saved', (
    tester,
  ) async {
    // Already scheduled, so it has a server creation time.
    final saving = fakeScheduledMessage(
      status: ScheduledMessageStatus.preparingToSchedule,
      createdAt: DateTime.utc(2026, 10, 20),
    );

    await tester.pumpWidget(wrapWithMaterialApp(StreamScheduledMessageListItem(scheduledMessage: saving)));

    expect(find.byType(StreamLoadingSpinner), findsNothing);
    expect(find.text('Sending…'), findsNothing);
    expect(find.text('Uploading…'), findsNothing);
  });

  testWidgets('StreamScheduledMessageListItem says it is sending while it is being sent', (tester) async {
    final sending = fakeScheduledMessage(status: ScheduledMessageStatus.sending);

    await tester.pumpWidget(wrapWithMaterialApp(StreamScheduledMessageListItem(scheduledMessage: sending)));

    expect(find.byType(StreamLoadingSpinner), findsOneWidget);
    expect(find.text('Sending…'), findsOneWidget);
  });

  testWidgets('StreamScheduledMessageListItem says it is sending while a new message is scheduled', (tester) async {
    final scheduling = fakeScheduledMessage(status: ScheduledMessageStatus.preparingToSchedule);

    await tester.pumpWidget(wrapWithMaterialApp(StreamScheduledMessageListItem(scheduledMessage: scheduling)));

    expect(find.byType(StreamLoadingSpinner), findsOneWidget);
    expect(find.text('Sending…'), findsOneWidget);
  });

  testWidgets('StreamScheduledMessageListItem says it is uploading while its attachments upload', (tester) async {
    await tester.pumpWidget(wrapWithMaterialApp(StreamScheduledMessageListItem(scheduledMessage: uploading())));

    expect(find.text('Uploading…'), findsOneWidget);
  });

  testWidgets('StreamScheduledMessageListItem says why it could not be sent', (tester) async {
    await tester.pumpWidget(wrapWithMaterialApp(StreamScheduledMessageListItem(scheduledMessage: failed())));

    expect(find.text('This channel now needs approval. Schedule it again.'), findsOneWidget);
  });

  testWidgets('StreamScheduledMessageListItem says an attachment failed to upload', (tester) async {
    final uploadFailed = fakeScheduledMessage(
      status: ScheduledMessageStatus.failed,
      failure: const ScheduledMessageSchedulingFailed(),
      attachments: [
        Attachment(
          type: AttachmentType.image,
          uploadState: const UploadState.failed(error: 'Offline'),
        ),
      ],
    );

    await tester.pumpWidget(wrapWithMaterialApp(StreamScheduledMessageListItem(scheduledMessage: uploadFailed)));

    expect(find.text("Couldn't upload attachment."), findsOneWidget);
  });

  testWidgets(
    'StreamScheduledMessageListItem says a failed edit with an attachment that failed to upload left the earlier version scheduled',
    (
      tester,
    ) async {
      final editFailed = fakeScheduledMessage(
        status: ScheduledMessageStatus.failed,
        failure: const ScheduledMessageUpdatingFailed(isRetriable: true),
        attachments: [
          Attachment(
            type: AttachmentType.image,
            uploadState: const UploadState.failed(error: 'Offline'),
          ),
        ],
        createdAt: DateTime(2026, 10, 20),
      );

      await tester.pumpWidget(wrapWithMaterialApp(StreamScheduledMessageListItem(scheduledMessage: editFailed)));

      expect(find.text("The edit wasn't saved. The earlier version is still scheduled."), findsOneWidget);
    },
  );

  testWidgets('StreamScheduledMessageListItem says a failed edit left the earlier version scheduled', (tester) async {
    final editFailed = fakeScheduledMessage(
      status: ScheduledMessageStatus.failed,
      failure: const ScheduledMessageUpdatingFailed(isRetriable: true),
      createdAt: DateTime(2026, 10, 20),
    );

    await tester.pumpWidget(wrapWithMaterialApp(StreamScheduledMessageListItem(scheduledMessage: editFailed)));

    expect(find.text("The edit wasn't saved. The earlier version is still scheduled."), findsOneWidget);
  });

  testWidgets("StreamScheduledMessageListItem says why the server couldn't send one, not that an edit failed", (
    tester,
  ) async {
    await tester.pumpWidget(wrapWithMaterialApp(StreamScheduledMessageListItem(scheduledMessage: failed())));

    expect(find.text("The edit wasn't saved. The earlier version is still scheduled."), findsNothing);
  });

  testWidgets(
    'StreamScheduledMessageListItem says the quoted message was deleted when an invalid message quotes a deleted one',
    (tester) async {
      final quoted = Message(id: 'quoted', text: 'Ready?', type: MessageType.deleted);
      final invalid = fakeScheduledMessage(
        status: ScheduledMessageStatus.failed,
        failure: const ScheduledMessageSendingFailed(reason: ScheduledMessageSendingFailureReason.invalidMessage),
        createdAt: DateTime(2026, 10, 20),
        quotedMessage: quoted,
      );

      await tester.pumpWidget(wrapWithMaterialApp(StreamScheduledMessageListItem(scheduledMessage: invalid)));

      expect(find.text('The quoted message was deleted. Edit it to remove the quote.'), findsOneWidget);
    },
  );

  testWidgets('StreamScheduledMessageListItem dims the scheduled time of one that could not be sent', (tester) async {
    await tester.pumpWidget(wrapWithMaterialApp(StreamScheduledMessageListItem(scheduledMessage: failed())));

    final colorScheme = tester.element(find.byType(StreamScheduledMessageListItem)).streamColorScheme;
    final scheduledAt = tester.widget<Text>(find.text('Send Wed, Oct 21 at 8:00\u202fAM'));
    expect(scheduledAt.style?.color, colorScheme.textDisabled);
  });

  testWidgets('StreamScheduledMessageListItem tints the background when selected', (tester) async {
    await tester.pumpWidget(
      wrapWithMaterialApp(StreamScheduledMessageListItem(scheduledMessage: fakeScheduledMessage(), selected: true)),
    );

    final colorScheme = tester.element(find.byType(StreamScheduledMessageListItem)).streamColorScheme;
    expect(_itemBackground(tester), Color.alphaBlend(colorScheme.backgroundSelected, colorScheme.backgroundApp));
  });

  testWidgets('StreamScheduledMessageListItem uses the background color of its theme', (tester) async {
    await tester.pumpWidget(
      wrapWithMaterialApp(
        StreamScheduledMessageListItemTheme(
          data: const StreamScheduledMessageListItemThemeData(backgroundColor: WidgetStatePropertyAll(Colors.red)),
          child: StreamScheduledMessageListItem(scheduledMessage: fakeScheduledMessage()),
        ),
      ),
    );

    expect(_itemBackground(tester), Colors.red);
  });
}

Color? _itemBackground(WidgetTester tester) {
  final ink = tester.widget<Ink>(
    find.descendant(of: find.byType(StreamScheduledMessageListItem), matching: find.byType(Ink)).first,
  );
  return (ink.decoration! as ShapeDecoration).color;
}
