// How a refused command is explained in an app laid out like a real one, with
// StreamChat and the snackbar scope above the Navigator.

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
  final giphy = Command(name: 'giphy');

  testWidgets('shows why a tapped command cannot run while quoting', (tester) async {
    final controller = await _pumpApp(tester, commands: [ban]);
    controller.quote(Message(id: 'quoted', text: 'hi'));
    await _type(tester, '/ba');

    await tester.tap(find.text('Ban'));
    await tester.pumpAndSettle();

    final translations = tester.element(find.byType(StreamMessageComposer)).translations;
    expect(_commands, findsNothing);
    expect(find.text(translations.commandUnavailableWhileQuotingError).hitTestable(), findsOneWidget);
  });

  testWidgets('shows why a typed command cannot be sent while quoting, over the commands still open', (tester) async {
    final controller = await _pumpApp(tester, commands: [ban]);
    controller.quote(Message(id: 'quoted', text: 'hi'));
    await _type(tester, '/ban');
    expect(_commands, findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pumpAndSettle();

    final translations = tester.element(find.byType(StreamMessageComposer)).translations;
    expect(_commands, findsNothing);
    expect(find.text(translations.commandUnavailableWhileQuotingError).hitTestable(), findsOneWidget);
    expect(tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus, isTrue);
  });

  testWidgets('offers the commands again, still dimmed, on the next keystroke after a refused tap', (tester) async {
    final controller = await _pumpApp(tester, commands: [ban]);
    controller.quote(Message(id: 'quoted', text: 'hi'));
    await _type(tester, '/ba');
    await tester.tap(find.text('Ban'));
    await tester.pumpAndSettle();

    await _type(tester, '/ban');

    expect(_commands, findsOneWidget);
    final row = find.ancestor(of: find.text('Ban'), matching: find.byType(Opacity));
    expect(tester.widget<Opacity>(row.first).opacity, lessThan(1));
  });

  testWidgets('shows why a tapped command cannot run while editing', (tester) async {
    final controller = await _pumpApp(tester, commands: [giphy]);
    controller.edit(Message(id: 'edited', text: 'hi', createdAt: DateTime.utc(2026, 10, 29)));
    await tester.pumpAndSettle();
    await _type(tester, '/gi');

    await tester.tap(find.text('Giphy'));
    await tester.pumpAndSettle();

    final translations = tester.element(find.byType(StreamMessageComposer)).translations;
    expect(find.text(translations.commandUnavailableWhileEditingError).hitTestable(), findsOneWidget);
  });

  group('when / is typed', () {
    testWidgets('explains why a command cannot run when a quote is added while the commands show', (tester) async {
      final controller = await _pumpApp(tester, commands: [ban]);
      await _type(tester, '/ba');

      controller.quote(Message(id: 'quoted', text: 'hi'));
      await tester.tap(find.text('Ban'));
      await tester.pumpAndSettle();

      final translations = tester.element(find.byType(StreamMessageComposer)).translations;
      expect(find.text(translations.commandUnavailableWhileQuotingError), findsOneWidget);
    });

    testWidgets('explains why a command a custom builder offers cannot run while quoting', (tester) async {
      final controller = await _pumpApp(
        tester,
        commands: [ban],
        autocompleteBuilder: _drawOwnCommands,
      );
      controller.quote(Message(id: 'quoted', text: 'hi'));
      await _type(tester, '/ba');

      await tester.tap(find.text('own ban'));
      await tester.pumpAndSettle();

      final translations = tester.element(find.byType(StreamMessageComposer)).translations;
      expect(find.text(translations.commandUnavailableWhileQuotingError), findsOneWidget);
    });

    testWidgets('closes the explanation once a command that can run is picked', (tester) async {
      final controller = await _pumpApp(tester, commands: [ban, giphy]);
      controller.quote(Message(id: 'quoted', text: 'hi'));
      await _type(tester, '/ba');
      await tester.tap(find.text('Ban'));
      await tester.pumpAndSettle();
      final translations = tester.element(find.byType(StreamMessageComposer)).translations;
      expect(find.text(translations.commandUnavailableWhileQuotingError), findsOneWidget);

      await _type(tester, '/gi');
      await tester.tap(find.text('Giphy'));
      await tester.pumpAndSettle();

      expect(find.text(translations.commandUnavailableWhileQuotingError), findsNothing);
    });
  });
}

final _commands = find.byType(StreamAutocompleteOptions<StreamCommandOption>);

// Types [text] into the field, which focuses it, and waits out the debounce.
Future<void> _type(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(EditableText), text);
  await tester.pump(const Duration(milliseconds: 301));
  await tester.pumpAndSettle();
}

// Pumps an app with StreamChat and a snackbar scope above its Navigator, and
// a page with a composer on a channel offering [commands].
Future<StreamMessageComposerController> _pumpApp(
  WidgetTester tester, {
  required List<Command> commands,
  StreamComponentBuilder<StreamAutocompleteViewProps>? autocompleteBuilder,
}) async {
  final client = MockClient();
  final clientState = MockClientState();
  final channel = MockChannel(ownCapabilities: const [ChannelCapability.sendMessage, ChannelCapability.uploadFile]);
  final channelState = MockChannelState();
  when(() => client.state).thenReturn(clientState);
  when(() => clientState.currentUser).thenReturn(OwnUser(id: 'user-id'));
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'user-id')));
  when(() => channel.state).thenReturn(channelState);
  when(() => channel.client).thenReturn(client);
  when(() => channel.config).thenReturn(ChannelConfig(commands: commands));
  when(channel.getRemainingCooldown).thenReturn(0);
  when(() => channelState.members).thenReturn(const []);
  when(() => channelState.membersStream).thenAnswer((_) => Stream.value(const []));
  when(() => channelState.messages).thenReturn(const []);
  when(() => channelState.messagesStream).thenAnswer((_) => Stream.value(const []));
  when(() => channelState.draft).thenReturn(null);
  when(() => channelState.draftStream).thenAnswer((_) => Stream.value(null));

  final controller = StreamMessageComposerController(channel: channel);
  addTearDown(controller.dispose);

  await tester.pumpWidget(
    MaterialApp(
      builder: (context, child) => StreamChat(
        client: client,
        connectivityStream: Stream.value([ConnectivityResult.mobile]),
        child: StreamSnackbarScope(child: child!),
      ),
      home: StreamChannel(
        channel: channel,
        child: Scaffold(
          body: Column(
            children: [
              const Expanded(child: SizedBox.expand()),
              StreamMessageComposer(
                controller: controller,
                autocompleteBuilder: autocompleteBuilder,
              ),
            ],
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return controller;
}

// Draws the commands as plain buttons of its own.
Widget _drawOwnCommands(BuildContext context, StreamAutocompleteViewProps props) {
  return switch (props.suggestions) {
    final StreamAutocompleteValue<StreamCommandOption> value when value.hasOptions => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final option in value.options)
          TextButton(
            onPressed: () => props.onSelect?.call(option),
            child: Text('own ${option.command.name}'),
          ),
      ],
    ),
    _ => const SizedBox.shrink(),
  };
}
