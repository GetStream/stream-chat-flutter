import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:record/record.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:stream_core_flutter/chat.dart' as core;

import '../fakes.dart';
import '../mocks.dart';

void main() {
  final originalRecordPlatform = RecordPlatform.instance;
  setUp(() => RecordPlatform.instance = FakeRecordPlatform());
  tearDown(() => RecordPlatform.instance = originalRecordPlatform);

  const url = 'https://example.com';

  testWidgets('sends without scraping links the composer already previewed', (tester) async {
    final (:client, :channel) = _channel();
    when(
      () => client.enrichUrl(any()),
    ).thenAnswer((_) async => const Result.success(OGAttachmentResponse(duration: '1ms', ogScrapeUrl: url)));
    await _pumpComposer(tester, client: client, channel: channel);

    await _typeText(tester, 'look $url');
    expect(_linkPreview, findsOneWidget);
    await _send(tester);

    verify(() => channel.sendMessage(any(), skipEnrichUrl: true)).called(1);
  });

  testWidgets('sends without scraping links once the user dismissed the preview', (tester) async {
    final (:client, :channel) = _channel();
    when(
      () => client.enrichUrl(any()),
    ).thenAnswer((_) async => const Result.success(OGAttachmentResponse(duration: '1ms', ogScrapeUrl: url)));
    await _pumpComposer(tester, client: client, channel: channel);

    await _typeText(tester, 'look $url');
    tester.widget<core.StreamMessageComposerLinkPreviewAttachment>(_linkPreview).props.onRemovePressed!();
    await tester.pumpAndSettle();
    expect(_linkPreview, findsNothing);
    await _send(tester);

    verify(() => channel.sendMessage(any(), skipEnrichUrl: true)).called(1);
  });

  testWidgets('lets the server scrape links the composer could not preview', (tester) async {
    final (:client, :channel) = _channel();
    const error = StreamApiException(code: StreamErrorCode.inputError, message: 'no og data', statusCode: 400);
    when(() => client.enrichUrl(any())).thenAnswer((_) async => const Result.failure(error));
    await _pumpComposer(tester, client: client, channel: channel);

    await _typeText(tester, 'look $url');
    expect(_linkPreview, findsNothing);
    await _send(tester);

    verify(() => channel.sendMessage(any(), skipEnrichUrl: false)).called(1);
  });

  testWidgets('updates without scraping links when the edited message has a preview', (tester) async {
    final (:client, :channel) = _channel();
    final controller = StreamMessageComposerController();
    addTearDown(controller.dispose);
    controller.editMessage(
      Message(
        id: 'edited',
        text: 'look $url',
        createdAt: DateTime(2026),
        attachments: [Attachment(ogScrapeUrl: url, titleLink: url)],
      ),
    );
    await _pumpComposer(tester, client: client, channel: channel, controller: controller);

    await _typeText(tester, 'look $url again');
    await _send(tester);

    verify(() => channel.updateMessage(any(), skipEnrichUrl: true)).called(1);
  });
}

final _linkPreview = find.byType(core.StreamMessageComposerLinkPreviewAttachment);

Future<void> _typeText(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(TextField), text);
  // Link previews update behind a 350ms debounce; advance past it.
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pumpAndSettle();
}

Future<void> _send(WidgetTester tester) async {
  await tester.tap(find.byKey(const ValueKey('send_key')));
  await tester.pumpAndSettle();
}

({MockClient client, MockChannel channel}) _channel() {
  final client = MockClient();
  final clientState = MockClientState();
  final channel = MockChannel(
    ownCapabilities: const [ChannelCapability.sendMessage, ChannelCapability.sendLinks],
  );
  final channelState = MockChannelState();

  registerFallbackValue(Message());
  when(() => client.state).thenReturn(clientState);
  when(() => clientState.currentUser).thenReturn(OwnUser(id: 'user-id'));
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'user-id')));
  when(() => channel.state).thenReturn(channelState);
  when(() => channel.client).thenReturn(client);
  when(channel.getRemainingCooldown).thenReturn(0);
  when(() => channelState.members).thenReturn([]);
  when(() => channelState.membersStream).thenAnswer((_) => Stream.value([]));
  when(() => channelState.messages).thenReturn([]);
  when(() => channelState.messagesStream).thenAnswer((_) => Stream.value([]));
  when(() => channelState.draft).thenReturn(null);
  when(() => channelState.draftStream).thenAnswer((_) => Stream.value(null));
  when(
    () => channel.sendMessage(any(), skipEnrichUrl: any(named: 'skipEnrichUrl')),
  ).thenAnswer((_) async => Result.success(SendMessageResponse(duration: '0ms', message: Message())));
  when(
    () => channel.updateMessage(any(), skipEnrichUrl: any(named: 'skipEnrichUrl')),
  ).thenAnswer((_) async => Result.success(UpdateMessageResponse(duration: '0ms', message: Message())));

  return (client: client, channel: channel);
}

Future<void> _pumpComposer(
  WidgetTester tester, {
  required MockClient client,
  required MockChannel channel,
  StreamMessageComposerController? controller,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: StreamChat(
        client: client,
        connectivityStream: Stream.value([ConnectivityResult.mobile]),
        child: StreamChannel(
          channel: channel,
          child: Scaffold(
            body: StreamMessageComposer(messageComposerController: controller, enableVoiceRecording: false),
          ),
        ),
      ),
    ),
  );

  await tester.pumpAndSettle();
}
