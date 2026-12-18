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

  testWidgets('shows the options of a custom trigger', (tester) async {
    await _pumpComposer(
      tester,
      triggers: [...StreamMessageComposerConfig.defaultAutocompleteTriggers, const _EmojiTrigger()],
    );

    await _type(tester, 'hi :fi');

    expect(find.text('emoji for fi'), findsOneWidget);
  });

  testWidgets('starts a command picked after /', (tester) async {
    final controller = await _pumpComposer(tester);
    await _type(tester, '/ba');

    await tester.tap(find.text('Ban'));
    await tester.pumpAndSettle();

    expect(controller.value.command?.name, 'ban');
  });

  testWidgets('explains a command that cannot be used instead of starting it', (tester) async {
    final controller = await _pumpComposer(tester);
    controller.quote(
      Message(
        id: 'quoted',
        text: 'hi',
        user: User(id: 'other'),
      ),
    );
    await _type(tester, '/ba');

    await tester.tap(find.text('Ban'));
    await tester.pumpAndSettle();

    expect(controller.value.command, isNull);
    expect(find.text('Not available while replying'), findsOneWidget);
  });

  testWidgets('records a role picked after @ and writes its name', (tester) async {
    final channel = MockChannel(
      ownCapabilities: const [ChannelCapability.sendMessage, ChannelCapability.notifyRole],
    );
    final role = Role(
      name: 'admin',
      custom: false,
      scopes: const [],
      createdAt: DateTime.utc(2024),
      updatedAt: DateTime.utc(2024),
    );
    final controller = await _pumpComposer(tester, withChannel: channel);
    final client = channel.client;
    final state = channel.state!;
    // Every member is known, so people are matched locally; there are none.
    when(() => channel.memberCount).thenReturn(0);
    when(() => state.watchers).thenReturn(const []);
    when(() => client.searchRoles('adm')).thenAnswer(
      (_) async => Result.success(SearchRolesResponse(duration: '0.01ms', roles: [role])),
    );
    await _type(tester, 'hi @adm');

    await tester.tap(find.text('@admin'));
    await tester.pumpAndSettle();

    expect(controller.value.mentions, [const StreamRoleMention(role: 'admin')]);
    expect(controller.text, 'hi @admin ');
  });
}

Future<void> _type(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(EditableText), text);
  // Past the debounce before the options are looked up.
  await tester.pump(const Duration(milliseconds: 350));
  await tester.pumpAndSettle();
}

// Pumps a composer on a channel with a `/ban` command, whose controller has
// [triggers], and which builds emoji suggestions.
Future<StreamMessageComposerController> _pumpComposer(
  WidgetTester tester, {
  List<StreamAutocompleteTrigger> triggers = StreamMessageComposerConfig.defaultAutocompleteTriggers,
  MockChannel? withChannel,
}) async {
  final client = MockClient();
  final clientState = MockClientState();
  final channel = withChannel ?? MockChannel();
  final channelState = MockChannelState();

  when(() => client.state).thenReturn(clientState);
  when(() => clientState.currentUser).thenReturn(OwnUser(id: 'user-id'));
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'user-id')));
  when(() => channel.state).thenReturn(channelState);
  when(() => channel.client).thenReturn(client);
  when(() => channel.lastMessageAt).thenReturn(DateTime.parse('2020-06-22 12:00:00'));
  when(() => channel.custom).thenReturn({'name': 'test'});
  when(() => channel.customStream).thenAnswer((_) => Stream.value({'name': 'test'}));
  when(() => channel.config).thenReturn(
    ChannelConfig(
      commands: [Command(name: 'ban', set: CommandSet.moderation)],
    ),
  );
  when(() => channelState.members).thenReturn(const []);
  when(() => channelState.membersStream).thenAnswer((_) => Stream.value(const []));
  when(() => channelState.messages).thenReturn(const []);
  when(() => channelState.messagesStream).thenAnswer((_) => Stream.value(const []));
  when(() => channelState.draft).thenReturn(null);
  when(() => channelState.draftStream).thenAnswer((_) => Stream.value(null));

  final controller = StreamMessageComposerController(
    channel: channel,
    config: StreamMessageComposerConfig(autocompleteTriggers: triggers),
  );
  addTearDown(controller.dispose);

  await tester.pumpWidget(
    MaterialApp(
      home: StreamChat(
        client: client,
        child: StreamChannel(
          channel: channel,
          child: Scaffold(
            body: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                StreamMessageComposer(
                  controller: controller,
                  autocompleteBuilder: _drawEmoji,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return controller;
}

// Suggests the text typed after `:` as its only emoji.
final class _EmojiTrigger extends StreamAutocompleteTrigger<String> {
  const _EmojiTrigger() : super(character: ':');

  @override
  List<String> search(StreamAutocompleteQuery query, StreamMessageComposerController controller) => [query.text];

  @override
  void select(String option, StreamMessageComposerController controller) {}
}

Widget _drawEmoji(BuildContext context, StreamAutocompleteViewProps props) {
  return switch (props.suggestions) {
    final StreamAutocompleteValue<String> value when value.hasOptions => Text('emoji for ${value.options.single}'),
    _ => DefaultStreamAutocompleteView(props: props),
  };
}
