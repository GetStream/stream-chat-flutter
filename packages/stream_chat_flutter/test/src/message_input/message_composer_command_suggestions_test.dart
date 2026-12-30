import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:record/record.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../fakes.dart';
import '../mocks.dart';

void main() {
  final originalRecordPlatform = RecordPlatform.instance;
  setUp(() => RecordPlatform.instance = FakeRecordPlatform());
  tearDown(() => RecordPlatform.instance = originalRecordPlatform);

  final ban = Command(name: 'ban', set: CommandSet.moderation);
  final giphy = Command(name: 'giphy', description: 'Post a random gif');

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
    'keeps the command suggestions closed when a click refocuses the field on desktop',
    variant: TargetPlatformVariant.only(TargetPlatform.macOS),
    (tester) async {
      await _pumpComposer(tester);
      await _typeText(tester, '/');
      await tester.tapAt(_outside, kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();

      await tester.tap(find.byType(TextField), kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();
      // Lets the announcement of the suggestions finish.
      await tester.pump(const Duration(seconds: 1));

      expect(_commandSuggestions, findsNothing);
    },
  );

  testWidgets(
    'shows the command suggestions again on the next keystroke after a click refocuses the field on desktop',
    variant: TargetPlatformVariant.only(TargetPlatform.macOS),
    (tester) async {
      await _pumpComposer(tester);
      await _typeText(tester, '/');
      await tester.tapAt(_outside, kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();
      await tester.tap(find.byType(TextField), kind: PointerDeviceKind.mouse);
      await tester.pumpAndSettle();

      await _typeText(tester, '/gi');
      // Lets the announcement of the suggestions finish.
      await tester.pump(const Duration(seconds: 1));

      expect(_commandSuggestions, findsOneWidget);
    },
  );

  group('when / is typed', () {
    testWidgets(
      'keeps the field focused when a click picks a command on desktop',
      variant: TargetPlatformVariant.only(TargetPlatform.macOS),
      (tester) async {
        await _pumpComposer(tester, channel: _commandChannel(commands: [giphy]));
        await _typeText(tester, '/gi');

        await tester.tap(find.text('Giphy'), kind: PointerDeviceKind.mouse);
        await tester.pumpAndSettle();

        expect(_composerHasFocus(tester), isTrue);
      },
    );

    testWidgets('builds each command row with the item builder of the command list', (tester) async {
      final controller = await _pumpComposer(
        tester,
        channel: _commandChannel(commands: [giphy]),
        autocompleteBuilder: (context, props) => switch (props.suggestions) {
          final StreamAutocompleteValue<StreamCommandOption> value => StreamCommandSuggestionList(
            suggestions: value,
            onSelect: props.onSelect,
            itemBuilder: (context, item) => TextButton(
              onPressed: item.onTap,
              child: Text('/${item.option.command.name}'),
            ),
          ),
          _ => DefaultStreamAutocompleteView(props: props),
        },
      );
      await _typeText(tester, '/gi');

      await tester.tap(find.text('/giphy'));
      await tester.pumpAndSettle();

      expect(controller.value.command, giphy);
    });

    testWidgets('builds the stock command rows with the command item component', (tester) async {
      await _pumpComposer(
        tester,
        channel: _commandChannel(commands: [giphy]),
        componentBuilders: StreamComponentBuilders(
          extensions: streamChatComponentBuilders(
            commandItem: (context, props) => Text('item for ${props.option.command.name}'),
          ),
        ),
      );

      await _typeText(tester, '/gi');

      expect(find.text('item for giphy'), findsOneWidget);
    });

    testWidgets('picks a command once the quote that blocked it is removed', (tester) async {
      final controller = await _pumpComposer(tester, channel: _commandChannel(commands: [ban]));
      controller.quote(Message(id: 'quoted', text: 'hi'));
      await _typeText(tester, '/ba');

      controller.clearQuote();
      await tester.tap(find.text('Ban'));
      await tester.pumpAndSettle();

      expect(controller.value.command, ban);
    });

    testWidgets('closes the commands when a quote added while they show blocks the tapped one', (tester) async {
      final controller = await _pumpComposer(tester, channel: _commandChannel(commands: [ban]));
      await _typeText(tester, '/ba');

      controller.quote(Message(id: 'quoted', text: 'hi'));
      await tester.tap(find.text('Ban'));
      await tester.pumpAndSettle();

      expect(_commandSuggestions, findsNothing);
    });

    testWidgets('gives onError a tapped command that cannot run', (tester) async {
      Object? reported;
      final controller = await _pumpComposer(
        tester,
        channel: _commandChannel(commands: [ban]),
        onError: (error, _) => reported = error,
      );
      controller.quote(Message(id: 'quoted', text: 'hi'));
      await _typeText(tester, '/ba');

      await tester.tap(find.text('Ban'));
      await tester.pumpAndSettle();

      expect(reported, isA<CommandBlockedError>().having((it) => it.reason, 'reason', CommandBlockedReason.quoting));
    });
  });
}

// A point on the message list area, above the composer.
const _outside = Offset(20, 20);

final _commandSuggestions = find.byWidgetPredicate((it) => it is StreamAutocompleteOptions<StreamCommandOption>);

bool _composerHasFocus(WidgetTester tester) {
  return tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus;
}

Future<void> _typeText(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(TextField), text);
  // Suggestions update behind a 300ms debounce; advance past it.
  await tester.pump(const Duration(milliseconds: 300));
  await tester.pumpAndSettle();
}

// A channel that offers [commands], or the giphy command without them.
MockChannel _commandChannel({List<Command>? commands}) {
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
      commands: commands ?? [Command(name: 'giphy', description: 'Post a random gif', args: '[text]')],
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

// Pumps a composer on [channel], or on a channel offering giphy, and returns
// its controller: [controller], or one created for it.
Future<StreamMessageComposerController> _pumpComposer(
  WidgetTester tester, {
  MockChannel? channel,
  StreamMessageComposerController? controller,
  StreamComponentBuilder<StreamAutocompleteViewProps>? autocompleteBuilder,
  StreamComponentBuilders? componentBuilders,
  ErrorListener? onError,
}) async {
  final composerChannel = channel ?? _commandChannel();
  final composerController = controller ?? StreamMessageComposerController(channel: composerChannel);
  if (controller == null) addTearDown(composerController.dispose);

  await tester.pumpWidget(
    MaterialApp(
      home: StreamChat(
        client: composerChannel.client,
        componentBuilders: componentBuilders,
        connectivityStream: Stream.value([ConnectivityResult.mobile]),
        child: StreamChannel(
          channel: composerChannel,
          child: Scaffold(
            body: Column(
              children: [
                const Expanded(child: SizedBox.expand()),
                StreamMessageComposer(
                  controller: composerController,
                  autocompleteBuilder: autocompleteBuilder,
                  onError: onError,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  await tester.pumpAndSettle();
  return composerController;
}
