import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';

void main() {
  testWidgets('suggests users outside the channel when the mention trigger includes every app user', (tester) async {
    final client = MockClient();
    final alice = User(id: 'alice-id', name: 'Alice');
    _stubAppUsers(client, [alice]);

    await _pumpComposer(tester, client: client);
    await _typeText(tester, '@ali');

    expect(find.descendant(of: _mentionSuggestions, matching: find.text('Alice')), findsOneWidget);
  });

  testWidgets('suggests the members a channel not created yet will be created with', (tester) async {
    final client = MockClient();
    final clientState = MockClientState();
    final jane = User(id: 'jane-id', name: 'Jane');
    final channel = MockChannel();
    when(() => client.state).thenReturn(clientState);
    when(() => clientState.currentUser).thenReturn(OwnUser(id: 'user-id'));
    when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'user-id')));
    when(() => clientState.users).thenReturn({jane.id: jane});
    when(() => channel.client).thenReturn(client);
    when(() => channel.state).thenReturn(null);
    when(() => channel.custom).thenReturn({
      'members': [jane.id],
    });
    when(channel.getRemainingCooldown).thenReturn(0);

    await tester.pumpWidget(
      MaterialApp(
        home: StreamChat(
          client: client,
          child: StreamChannel(
            channel: channel,
            showLoading: false,
            child: Scaffold(body: StreamMessageComposer(enableVoiceRecording: false)),
          ),
        ),
      ),
    );
    await _typeText(tester, '@ja');

    expect(find.descendant(of: _mentionSuggestions, matching: find.text('Jane')), findsOneWidget);
  });

  group('when @ is typed', () {
    final sam = User(id: 'sam', name: 'Sam');

    testWidgets('builds the mention rows with the item builder of the mention list', (tester) async {
      final controller = await _pumpChannelComposer(
        tester,
        members: [Member(user: sam)],
        autocompleteBuilder: (context, props) => switch (props.suggestions) {
          final StreamAutocompleteValue<StreamMention> value => StreamMentionSuggestionList(
            suggestions: value,
            onSelect: props.onSelect,
            itemBuilder: (context, item) => TextButton(
              onPressed: item.onTap,
              child: Text('row for ${item.mention.display}'),
            ),
          ),
          _ => DefaultStreamAutocompleteView(props: props),
        },
      );
      await _typeText(tester, '@sa');

      await tester.tap(find.text('row for Sam'));
      await tester.pumpAndSettle();

      expect(controller.value.mentions, contains(StreamUserMention(user: sam)));
    });

    testWidgets('builds the stock mention rows with the mention item component', (tester) async {
      await _pumpChannelComposer(
        tester,
        members: [Member(user: sam)],
        componentBuilders: StreamComponentBuilders(
          extensions: streamChatComponentBuilders(
            mentionItem: (context, props) => Text('item for ${props.mention.display}'),
          ),
        ),
      );

      await _typeText(tester, '@sa');

      expect(find.text('item for Sam'), findsOneWidget);
    });

    testWidgets('looks the members up once per query', (tester) async {
      final channel = _channel(members: [Member(user: sam)], memberCount: 50);
      when(
        () => channel.queryMembers(
          filter: any(named: 'filter'),
          pagination: any(named: 'pagination'),
        ),
      ).thenAnswer((_) async => QueryMembersResponse()..members = [Member(user: sam)]);
      await _pumpChannelComposer(tester, channel: channel);

      await _typeText(tester, '@sa');

      verify(
        () => channel.queryMembers(
          filter: any(named: 'filter'),
          pagination: any(named: 'pagination'),
        ),
      ).called(1);
    });
  });
}

final _mentionSuggestions = find.byType(StreamMentionSuggestionList);

void _stubAppUsers(MockClient client, List<User> users) {
  when(
    () => client.queryUsers(
      presence: any(named: 'presence'),
      filter: any(named: 'filter'),
      sort: any(named: 'sort'),
      pagination: any(named: 'pagination'),
    ),
  ).thenAnswer((_) async => QueryUsersResponse()..users = users);
}

Future<void> _typeText(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(TextField), text);
  // Suggestions update behind a 300ms debounce; advance past it.
  await tester.pump(const Duration(milliseconds: 300));
  await tester.pumpAndSettle();
}

// Pumps a composer whose mention trigger includes every app user, in a channel
// that holds no users, so any user suggestion can only come from the app-wide
// user search.
Future<void> _pumpComposer(
  WidgetTester tester, {
  required MockClient client,
}) async {
  final channel = MockChannel();
  final channelState = MockChannelState();

  when(() => channel.state).thenReturn(channelState);
  when(() => channel.client).thenReturn(client);
  when(channel.getRemainingCooldown).thenReturn(0);

  await tester.pumpWidget(
    MaterialApp(
      home: StreamChat(
        client: client,
        configData: StreamChatConfigurationData(
          messageComposer: const StreamMessageComposerConfig(
            autocompleteTriggers: [StreamCommandTrigger(), StreamMentionTrigger(includeAllAppUsers: true)],
          ),
        ),
        child: StreamChannel(
          channel: channel,
          child: Scaffold(
            body: StreamMessageComposer(),
          ),
        ),
      ),
    ),
  );

  await tester.pumpAndSettle();
}

// A channel holding [members], whose member count is [memberCount], or the
// number of [members] without one.
MockChannel _channel({
  List<Member> members = const [],
  int? memberCount,
}) {
  final client = MockClient();
  final clientState = MockClientState();
  final channel = MockChannel(
    ownCapabilities: const [ChannelCapability.sendMessage, ChannelCapability.uploadFile],
  );
  final channelState = MockChannelState();

  when(() => client.state).thenReturn(clientState);
  when(() => clientState.currentUser).thenReturn(OwnUser(id: 'user-id'));
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'user-id')));
  when(() => channel.state).thenReturn(channelState);
  when(() => channel.client).thenReturn(client);
  when(() => channel.lastMessageAt).thenReturn(DateTime.parse('2020-06-22 12:00:00'));
  when(() => channel.custom).thenReturn({'name': 'test'});
  when(() => channel.customStream).thenAnswer((_) => Stream.value({'name': 'test'}));
  when(() => channel.config).thenReturn(ChannelConfig());
  when(() => channel.memberCount).thenReturn(memberCount ?? members.length);
  when(channel.getRemainingCooldown).thenReturn(0);
  when(() => channelState.members).thenReturn(members);
  when(() => channelState.membersStream).thenAnswer((_) => Stream.value(members));
  when(() => channelState.watchers).thenReturn(const []);
  when(() => channelState.messages).thenReturn(const []);
  when(() => channelState.messagesStream).thenAnswer((_) => Stream.value(const []));
  when(() => channelState.draft).thenReturn(null);
  when(() => channelState.draftStream).thenAnswer((_) => Stream.value(null));
  return channel;
}

// Pumps a composer with the default triggers on [channel], or on a channel
// holding [members].
Future<StreamMessageComposerController> _pumpChannelComposer(
  WidgetTester tester, {
  MockChannel? channel,
  List<Member> members = const [],
  StreamComponentBuilder<StreamAutocompleteViewProps>? autocompleteBuilder,
  StreamComponentBuilders? componentBuilders,
}) async {
  final composerChannel = channel ?? _channel(members: members);
  final controller = StreamMessageComposerController(
    channel: composerChannel,
    config: const StreamMessageComposerConfig(draftsEnabled: false),
  );
  addTearDown(controller.dispose);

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
                  controller: controller,
                  autocompleteBuilder: autocompleteBuilder,
                  enableVoiceRecording: false,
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
