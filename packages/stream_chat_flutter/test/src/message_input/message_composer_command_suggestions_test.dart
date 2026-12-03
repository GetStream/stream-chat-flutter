import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:record/record.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../fakes.dart';
import '../mocks.dart';

void main() {
  final originalRecordPlatform = RecordPlatform.instance;
  setUp(() => RecordPlatform.instance = FakeRecordPlatform());
  tearDown(() => RecordPlatform.instance = originalRecordPlatform);

  testWidgets('closes the command suggestions on a tap outside the composer', (tester) async {
    await _pumpComposer(tester);
    await _typeText(tester, '/');
    expect(_commandSuggestions, findsOneWidget);

    await tester.tapAt(_outside);
    await tester.pumpAndSettle();

    expect(_commandSuggestions, findsNothing);
    expect(_composerHasFocus(tester), isTrue);
  });

  testWidgets('selects a command on a tap on a suggestion', (tester) async {
    final channel = _commandChannel();
    final controller = StreamMessageComposerController(channel: channel);
    addTearDown(controller.dispose);
    await _pumpComposer(tester, channel: channel, controller: controller);
    await _typeText(tester, '/');

    // Hold the press for a frame, so a tap outside on pointer down would have
    // removed the suggestion before the release.
    final suggestion = find.descendant(of: _commandSuggestions, matching: find.text('Giphy'));
    final gesture = await tester.startGesture(tester.getCenter(suggestion));
    await tester.pump(const Duration(milliseconds: 50));
    await gesture.up();
    await tester.pumpAndSettle();

    expect(controller.value.command?.name, 'giphy');
  });

  testWidgets('shows the command suggestions again on the next keystroke', (tester) async {
    await _pumpComposer(tester);
    await _typeText(tester, '/');
    await tester.tapAt(_outside);
    await tester.pumpAndSettle();

    await _typeText(tester, '/gi');

    expect(_commandSuggestions, findsOneWidget);
  });

  testWidgets(
    'shows the command suggestions again when a click refocuses the field on desktop',
    variant: TargetPlatformVariant.only(TargetPlatform.macOS),
    (tester) async {
      await _pumpComposer(tester);
      await _typeText(tester, '/');

      await tester.tapAt(_outside, kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();
      expect(_commandSuggestions, findsNothing);

      await tester.tap(find.byType(TextField), kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();

      expect(_commandSuggestions, findsOneWidget);
    },
  );
}

// A point on the message list area, above the composer.
const _outside = Offset(20, 20);

final _commandSuggestions = find.byType(StreamCommandAutocompleteOptions);

bool _composerHasFocus(WidgetTester tester) {
  return tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus;
}

Future<void> _typeText(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(TextField), text);
  // Suggestions update behind a 300ms debounce; advance past it.
  await tester.pump(const Duration(milliseconds: 300));
  await tester.pumpAndSettle();
}

// A channel that offers the giphy command.
MockChannel _commandChannel() {
  final client = MockClient();
  final clientState = MockClientState();
  final channel = MockChannel(ownCapabilities: const [ChannelCapability.sendMessage]);
  final channelState = MockChannelState();

  when(() => client.state).thenReturn(clientState);
  when(() => clientState.currentUser).thenReturn(OwnUser(id: 'user-id'));
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'user-id')));
  when(() => channel.state).thenReturn(channelState);
  when(() => channel.client).thenReturn(client);
  when(() => channel.config).thenReturn(
    ChannelConfig(
      commands: [Command(name: 'giphy', description: 'Post a random gif', args: '[text]')],
    ),
  );
  when(channel.getRemainingCooldown).thenReturn(0);
  when(() => channelState.members).thenReturn([]);
  when(() => channelState.membersStream).thenAnswer((_) => Stream.value([]));
  when(() => channelState.messages).thenReturn([]);
  when(() => channelState.messagesStream).thenAnswer((_) => Stream.value([]));
  when(() => channelState.draft).thenReturn(null);
  when(() => channelState.draftStream).thenAnswer((_) => Stream.value(null));
  return channel;
}

Future<void> _pumpComposer(
  WidgetTester tester, {
  MockChannel? channel,
  StreamMessageComposerController? controller,
}) async {
  final composerChannel = channel ?? _commandChannel();

  await tester.pumpWidget(
    MaterialApp(
      home: StreamChat(
        client: composerChannel.client,
        connectivityStream: Stream.value([ConnectivityResult.mobile]),
        child: StreamChannel(
          channel: composerChannel,
          child: Scaffold(
            body: Column(
              children: [
                const Expanded(child: SizedBox.expand()),
                StreamMessageComposer(controller: controller),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  await tester.pumpAndSettle();
}
