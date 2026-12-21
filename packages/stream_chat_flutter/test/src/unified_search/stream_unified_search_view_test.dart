import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';

void main() {
  setUpAll(() {
    registerFallbackValue(const SearchAllQuery(text: 'fallback'));
    registerFallbackValue(const Filter.raw(value: {}));
    registerFallbackValue(const PaginationParams());
  });

  testWidgets('asks to start typing before anything is searched', (tester) async {
    final client = _client((_) async => SearchAllResponse());
    await tester.pumpWidget(_wrap(client, _view(client)));

    expect(find.text('Start typing to search'), findsOneWidget);
  });

  testWidgets('shows each section that has results under its title', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()
        ..channels = SearchAllSection(items: [_channelState('general', 'General')])
        ..messages = SearchAllSection(items: [_message('Mateo shared the deck')]),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');

    expect(find.text('Channels'), findsOneWidget);
    expect(find.text('General'), findsOneWidget);
    expect(find.text('Messages'), findsOneWidget);
  });

  testWidgets('offers to see all of a section that has more results', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()..channels = SearchAllSection(items: [_channelState('a', 'A')], next: 'page-2'),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');

    expect(find.text('See all'), findsOneWidget);
  });

  testWidgets('does not offer to see all of a section without more results', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()..channels = SearchAllSection(items: [_channelState('a', 'A')]),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');

    expect(find.text('See all'), findsNothing);
  });

  testWidgets('hides a section that cannot be searched in the app', (tester) async {
    const unsupported = SearchAllSectionError(code: SearchAllErrorCode.unsupported);
    final client = _client(
      (_) async => SearchAllResponse()
        ..channels = SearchAllSection(items: [_channelState('a', 'A')])
        ..messages = const SearchAllSection(error: unsupported),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');

    expect(find.text('Messages'), findsNothing);
  });

  testWidgets('tells which section failed', (tester) async {
    const timeout = SearchAllSectionError(code: SearchAllErrorCode.backendTimeout);
    final client = _client(
      (_) async => SearchAllResponse()
        ..channels = SearchAllSection(items: [_channelState('a', 'A')])
        ..messages = const SearchAllSection(error: timeout),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');

    expect(find.text("Couldn't load messages"), findsOneWidget);
  });

  testWidgets('keeps the results of the sections that did not fail', (tester) async {
    const timeout = SearchAllSectionError(code: SearchAllErrorCode.backendTimeout);
    final client = _client(
      (_) async => SearchAllResponse()
        ..channels = SearchAllSection(items: [_channelState('a', 'A')])
        ..messages = const SearchAllSection(error: timeout),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');

    expect(find.text('A'), findsOneWidget);
  });

  testWidgets('says nothing matched when no section has results', (tester) async {
    final client = _client((_) async => SearchAllResponse()..channels = const SearchAllSection());
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'zzz');

    expect(find.text('No results for "zzz"'), findsOneWidget);
  });

  testWidgets('says the search failed when it fails as a whole', (tester) async {
    final client = _client((_) => Future.error(StreamChatNetworkError(ChatErrorCode.internalSystemError)));
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');

    expect(find.text("Couldn't load results"), findsOneWidget);
  });

  testWidgets('warns when the search reaches its longest length', (tester) async {
    final client = _client((_) async => SearchAllResponse());
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'a' * 80);

    expect(find.text('Searches can be up to 80 characters'), findsOneWidget);
  });

  testWidgets('opens a channel that is tapped', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()..channels = SearchAllSection(items: [_channelState('general', 'General')]),
    );
    final general = MockChannel();
    when(() => client.channel('messaging', id: 'general')).thenReturn(general);
    StreamUnifiedSearchChannelDetails? opened;
    await tester.pumpWidget(_wrap(client, _view(client, onChannelTap: (_, details) => opened = details)));

    await _search(tester, 'gen');
    await tester.tap(find.text('General'));

    expect(opened?.channel, general);
  });

  testWidgets('opens the message that is tapped', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()..messages = SearchAllSection(items: [_message('Mateo shared the deck')]),
    );
    StreamUnifiedSearchMessageDetails? opened;
    await tester.pumpWidget(_wrap(client, _view(client, onMessageTap: (_, details) => opened = details)));

    await _search(tester, 'mateo');
    await tester.tap(find.textContaining('shared the deck', findRichText: true));

    expect(opened?.message.text, 'Mateo shared the deck');
    verify(() => client.channel('messaging', id: 'general')).called(1);
  });

  testWidgets('opens the direct conversation with a tapped person', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        ),
    );
    final directChannel = MockChannel();
    when(
      () => client.queryChannelsOnline(
        filter: any(named: 'filter'),
        paginationParams: any(named: 'paginationParams'),
        messageLimit: any(named: 'messageLimit'),
        watch: any(named: 'watch'),
        presence: any(named: 'presence'),
      ),
    ).thenAnswer((_) async => [directChannel]);
    StreamUnifiedSearchChannelDetails? opened;
    await tester.pumpWidget(
      _wrap(
        client,
        _view(
          client,
          options: const StreamUnifiedSearchOptions(sections: [SearchAllEntity.users]),
          onChannelTap: (_, details) => opened = details,
        ),
      ),
    );

    await _search(tester, 'mateo');
    await tester.tap(find.text('Mateo'));
    await tester.pump();

    expect(opened?.channel, directChannel);
  });

  testWidgets('starts a chat with a tapped person without a direct conversation', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        ),
    );
    when(
      () => client.queryChannelsOnline(
        filter: any(named: 'filter'),
        paginationParams: any(named: 'paginationParams'),
        messageLimit: any(named: 'messageLimit'),
        watch: any(named: 'watch'),
        presence: any(named: 'presence'),
      ),
    ).thenAnswer((_) async => []);
    StreamUnifiedSearchUserDetails? started;
    await tester.pumpWidget(
      _wrap(
        client,
        _view(
          client,
          options: const StreamUnifiedSearchOptions(sections: [SearchAllEntity.users]),
          onStartChat: (_, details) => started = details,
        ),
      ),
    );

    await _search(tester, 'mateo');
    await tester.tap(find.text('Mateo'));
    await tester.pump();

    expect(started?.user.id, 'mateo');
  });

  testWidgets('shows every result of a section on see all', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()
        ..channels = SearchAllSection(
          items: [
            for (final name in ['A', 'B', 'C', 'D']) _channelState(name, name),
          ],
        ),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();

    expect(find.text('D'), findsOneWidget);
  });

  testWidgets('goes back from see all to every section', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()
        ..channels = SearchAllSection(
          items: [
            for (final name in ['A', 'B', 'C', 'D']) _channelState(name, name),
          ],
        ),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    expect(find.byType(StreamSearchInput), findsOneWidget);
  });

  testWidgets('says a tapped person could not be opened when the lookup fails', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        ),
    );
    when(
      () => client.queryChannelsOnline(
        filter: any(named: 'filter'),
        paginationParams: any(named: 'paginationParams'),
        messageLimit: any(named: 'messageLimit'),
        watch: any(named: 'watch'),
        presence: any(named: 'presence'),
      ),
    ).thenThrow(StreamChatNetworkError(ChatErrorCode.internalSystemError));
    const options = StreamUnifiedSearchOptions(sections: [SearchAllEntity.users]);
    await tester.pumpWidget(_wrap(client, _view(client, options: options)));

    await _search(tester, 'mateo');
    await tester.tap(find.text('Mateo'));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't open"), findsOneWidget);
  });

  testWidgets('shows only the first few results of each section', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()
        ..channels = SearchAllSection(
          items: [
            for (final name in ['A', 'B', 'C', 'D']) _channelState(name, name),
          ],
        ),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');

    expect(find.text('C'), findsOneWidget);
    expect(find.text('D'), findsNothing);
  });

  testWidgets('searches a failed section again when trying again', (tester) async {
    const timeout = SearchAllSectionError(code: SearchAllErrorCode.backendTimeout);
    final queries = <SearchAllQuery>[];
    final client = _client((query) async {
      queries.add(query);
      return SearchAllResponse()
        ..channels = SearchAllSection(items: [_channelState('a', 'A')])
        ..messages = const SearchAllSection(error: timeout);
    });
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');
    await tester.tap(find.text('Try Again'));
    await tester.pump();

    expect(queries.last.entities, {SearchAllEntity.messages});
  });

  testWidgets('searches everything again when trying again after the search failed', (tester) async {
    var searches = 0;
    final client = _client((_) {
      searches += 1;
      return Future.error(StreamChatNetworkError(ChatErrorCode.internalSystemError));
    });
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');
    await tester.tap(find.text('Try Again'));
    await tester.pump();

    expect(searches, 2);
  });

  testWidgets('goes back from see all to every section on a system back', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()
        ..channels = SearchAllSection(
          items: [
            for (final name in ['A', 'B', 'C', 'D']) _channelState(name, name),
          ],
        ),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.byType(StreamSearchInput), findsOneWidget);
  });

  testWidgets('passes a tapped person to onUserTap instead of looking up a conversation', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        ),
    );
    StreamUnifiedSearchUserDetails? picked;
    const options = StreamUnifiedSearchOptions(sections: [SearchAllEntity.users]);
    await tester.pumpWidget(
      _wrap(client, _view(client, options: options, onUserTap: (_, details) => picked = details)),
    );

    await _search(tester, 'mateo');
    await tester.tap(find.text('Mateo'));
    await tester.pump();

    expect(picked?.user.id, 'mateo');
    verifyNever(
      () => client.queryChannelsOnline(
        filter: any(named: 'filter'),
        paginationParams: any(named: 'paginationParams'),
        messageLimit: any(named: 'messageLimit'),
        watch: any(named: 'watch'),
        presence: any(named: 'presence'),
      ),
    );
  });
}

MockClient _client(Future<SearchAllResponse> Function(SearchAllQuery query) answer) {
  final client = MockClient();
  final clientState = client.state;
  when(() => clientState.currentUser).thenReturn(OwnUser(id: 'me', name: 'Me'));
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'me', name: 'Me')));
  when(() => client.searchAll(any(), cancelToken: any(named: 'cancelToken'))).thenAnswer(
    (invocation) => answer(invocation.positionalArguments.single as SearchAllQuery),
  );
  final channel = MockChannel();
  when(() => client.channel(any(), id: any(named: 'id'))).thenReturn(channel);
  return client;
}

Widget _view(
  MockClient client, {
  StreamUnifiedSearchOptions options = const StreamUnifiedSearchOptions(),
  StreamUnifiedSearchChannelCallback? onChannelTap,
  StreamUnifiedSearchMessageCallback? onMessageTap,
  StreamUnifiedSearchUserCallback? onUserTap,
  StreamUnifiedSearchUserCallback? onStartChat,
}) {
  return _ControllerHost(
    client: client,
    options: options,
    builder: (controller) => StreamUnifiedSearchView(
      controller: controller,
      onChannelTap: onChannelTap ?? (_, _) {},
      onMessageTap: onMessageTap ?? (_, _) {},
      onUserTap: onUserTap,
      onStartChat: onStartChat,
    ),
  );
}

Widget _wrap(MockClient client, Widget child) {
  return MaterialApp(
    home: StreamChat(
      client: client,
      child: Scaffold(body: child),
    ),
  );
}

Future<void> _search(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(TextField), text);
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pump();
}

ChannelState _channelState(String id, String name) {
  return ChannelState(
    channel: ChannelModel(type: 'messaging', id: id, extraData: {'name': name}, memberCount: 3),
  );
}

GetMessageResponse _message(String text) {
  return GetMessageResponse()
    ..message = Message(
      id: 'message-$text',
      text: text,
      user: User(id: 'mateo', name: 'Mateo'),
    )
    ..channel = ChannelModel(type: 'messaging', id: 'general', extraData: const {'name': 'General'});
}

// Owns the search controller, like a screen that shows the view does.
class _ControllerHost extends StatefulWidget {
  const _ControllerHost({required this.client, required this.options, required this.builder});

  final MockClient client;
  final StreamUnifiedSearchOptions options;
  final Widget Function(StreamUnifiedSearchController controller) builder;

  @override
  State<_ControllerHost> createState() => _ControllerHostState();
}

class _ControllerHostState extends State<_ControllerHost> {
  late final _controller = StreamUnifiedSearchController(client: widget.client, options: widget.options);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(_controller);
}
