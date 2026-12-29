import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';

void main() {
  setUpAll(() {
    registerFallbackValue(const SearchAllQuery(text: 'fallback'));
  });

  testWidgets('names the section', (tester) async {
    final client = _client(
      SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        ),
    );
    final controller = _usersController(client, 'mateo');
    await tester.pumpWidget(_wrap(client, StreamUnifiedSearchSectionView(controller: controller)));
    await tester.pumpAndSettle();

    expect(find.text('People'), findsOneWidget);
  });

  testWidgets('names the searched text', (tester) async {
    final client = _client(
      SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        ),
    );
    final controller = _usersController(client, 'mateo');
    await tester.pumpWidget(_wrap(client, StreamUnifiedSearchSectionView(controller: controller)));
    await tester.pumpAndSettle();

    expect(find.text('Results for "mateo"'), findsOneWidget);
  });

  testWidgets('lists the results of its controller', (tester) async {
    final client = _client(
      SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        ),
    );
    final controller = _usersController(client, 'mateo');
    await tester.pumpWidget(_wrap(client, StreamUnifiedSearchSectionView(controller: controller)));
    await tester.pumpAndSettle();

    expect(find.text('Mateo'), findsOneWidget);
  });

  testWidgets('passes a tapped person to onUserTap', (tester) async {
    final client = _client(
      SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        ),
    );
    final controller = _usersController(client, 'mateo');
    StreamUnifiedSearchUserTapDetails? picked;
    await tester.pumpWidget(
      _wrap(
        client,
        StreamUnifiedSearchSectionView(controller: controller, onUserTap: (_, details) => picked = details),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mateo'));

    expect(picked?.user.id, 'mateo');
  });

  testWidgets('passes a tapped channel to onChannelTap', (tester) async {
    final client = _client(_channelsPage());
    final channel = MockChannel();
    when(() => client.channel('messaging', id: 'design')).thenReturn(channel);
    final controller = _channelsController(client, 'design');
    StreamUnifiedSearchChannelTapDetails? picked;
    await tester.pumpWidget(
      _wrap(
        client,
        StreamUnifiedSearchSectionView(controller: controller, onChannelTap: (_, details) => picked = details),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Design'));

    expect(picked?.channel, channel);
  });

  testWidgets('passes a tapped message to onMessageTap', (tester) async {
    final result = SearchMessageResult(
      message: Message(
        id: 'deck',
        text: 'The deck',
        user: User(id: 'mateo', name: 'Mateo'),
      ),
      channel: ChannelModel(type: 'messaging', id: 'general'),
    );
    final client = _client(SearchAllResponse()..messages = SearchAllSection(items: [result]));
    final channel = MockChannel();
    when(() => client.channel('messaging', id: 'general')).thenReturn(channel);
    final search = StreamUnifiedSearchController(client: client)..search('deck');
    final controller = search.createMessagesController();
    search.dispose();
    addTearDown(controller.dispose);
    StreamUnifiedSearchMessageTapDetails? picked;
    await tester.pumpWidget(
      _wrap(
        client,
        StreamUnifiedSearchSectionView(controller: controller, onMessageTap: (_, details) => picked = details),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('The deck', findRichText: true));

    expect(picked?.message.id, 'deck');
    expect(picked?.channel, channel);
  });

  testWidgets('draws its rows with a registered builder', (tester) async {
    final client = _client(_channelsPage());
    final controller = _channelsController(client, 'design');
    await tester.pumpWidget(
      _wrap(
        client,
        StreamUnifiedSearchSectionView(controller: controller),
        builders: streamChatComponentBuilders(
          unifiedSearchChannelItem: (context, props) => Text('Channel ${props.channel.channel?.id}'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Channel design'), findsOneWidget);
  });

  testWidgets('says nothing matched when the section has no results', (tester) async {
    final client = _client(SearchAllResponse()..users = const SearchAllSection());
    final controller = _usersController(client, 'zzz');
    await tester.pumpWidget(_wrap(client, StreamUnifiedSearchSectionView(controller: controller)));
    await tester.pumpAndSettle();

    expect(find.text('No results for "zzz"'), findsOneWidget);
  });

  testWidgets('loads the section again when trying again after it failed', (tester) async {
    final client = _client(SearchAllResponse());
    final responses = [
      SearchAllResponse()..users = const SearchAllSection(error: SearchAllSectionError(code: .backendTimeout)),
      SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        ),
    ];
    _answerWith(client, (_) async => responses.removeAt(0));
    final controller = _usersController(client, 'mateo');
    await tester.pumpWidget(_wrap(client, StreamUnifiedSearchSectionView(controller: controller)));
    await tester.pumpAndSettle();
    expect(find.text("Couldn't load results"), findsOneWidget);

    await tester.tap(find.text('Try Again'));
    await tester.pumpAndSettle();

    expect(find.text('Mateo'), findsOneWidget);
  });

  testWidgets('adds the next page to the results', (tester) async {
    final client = _client(SearchAllResponse());
    _answerWith(client, (query) async {
      if (query.next == null) return _usersPage(['Mateo', 'Mathis', 'Matteo'], next: 'page-2');
      return _usersPage(['Matthew']);
    });
    final controller = _usersController(client, 'mat');
    await tester.pumpWidget(_wrap(client, StreamUnifiedSearchSectionView(controller: controller)));
    await tester.pumpAndSettle();

    expect(find.text('Mateo'), findsOneWidget);
    expect(find.text('Matthew'), findsOneWidget);
  });

  testWidgets('keeps the results when the next page fails', (tester) async {
    final client = _client(SearchAllResponse());
    _answerWith(client, (query) async {
      if (query.next == null) return _usersPage(['Mateo', 'Mathis', 'Matteo'], next: 'page-2');
      return SearchAllResponse()..users = const SearchAllSection(error: SearchAllSectionError(code: .backendTimeout));
    });
    final controller = _usersController(client, 'mat');
    await tester.pumpWidget(_wrap(client, StreamUnifiedSearchSectionView(controller: controller)));
    await tester.pumpAndSettle();

    expect(find.text('Mateo'), findsOneWidget);
    expect(find.byType(StreamScrollViewLoadMoreError), findsOneWidget);
  });

  testWidgets('trying again loads the failed page once and keeps the first page', (tester) async {
    var firstPageLoads = 0;
    var nextPageLoads = 0;
    final client = _client(SearchAllResponse());
    _answerWith(client, (query) async {
      if (query.next == null) {
        firstPageLoads += 1;
        return _usersPage(['Mateo', 'Mathis', 'Matteo'], next: 'page-2');
      }

      nextPageLoads += 1;
      final isRetry = nextPageLoads > 1;
      await Future<void>.delayed(const Duration(milliseconds: 300));
      if (isRetry) return _usersPage(['Matthew']);
      return SearchAllResponse()..users = const SearchAllSection(error: SearchAllSectionError(code: .backendTimeout));
    });
    final controller = _usersController(client, 'mat');
    await tester.pumpWidget(_wrap(client, StreamUnifiedSearchSectionView(controller: controller)));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(StreamScrollViewLoadMoreError));
    await tester.pumpAndSettle();

    expect(find.text('Matthew'), findsOneWidget);
    expect(firstPageLoads, 1);
    expect(nextPageLoads, 2);
  });
}

MockClient _client(SearchAllResponse response) {
  final client = MockClient();
  final clientState = client.state;
  when(() => clientState.currentUser).thenReturn(OwnUser(id: 'me', name: 'Me'));
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'me', name: 'Me')));
  when(() => client.searchAll(any(), cancelToken: any(named: 'cancelToken'))).thenAnswer((_) async => response);
  return client;
}

// A controller of every user matching [query], disposed when the test ends.
StreamUnifiedSearchSectionController<User> _usersController(
  MockClient client,
  String query,
) {
  final search = StreamUnifiedSearchController(
    client: client,
    options: const StreamUnifiedSearchOptions(sections: {.users}),
  )..search(query);
  final controller = search.createUsersController();
  search.dispose();
  addTearDown(controller.dispose);
  return controller;
}

// A controller of every channel matching [query], disposed when the test ends.
StreamUnifiedSearchSectionController<ChannelState> _channelsController(
  MockClient client,
  String query,
) {
  final search = StreamUnifiedSearchController(client: client)..search(query);
  final controller = search.createChannelsController();
  search.dispose();
  addTearDown(controller.dispose);
  return controller;
}

Widget _wrap(
  MockClient client,
  Widget child, {
  Iterable<StreamComponentBuilderExtension<Object>>? builders,
}) {
  return MaterialApp(
    builder: (context, app) => StreamChat(
      client: client,
      componentBuilders: switch (builders) {
        final builders? => StreamComponentBuilders(extensions: builders),
        null => null,
      },
      child: app,
    ),
    home: child,
  );
}

void _answerWith(
  MockClient client,
  Future<SearchAllResponse> Function(SearchAllQuery query) answer,
) {
  when(() => client.searchAll(any(), cancelToken: any(named: 'cancelToken'))).thenAnswer(
    (invocation) => answer(invocation.positionalArguments.single as SearchAllQuery),
  );
}

SearchAllResponse _usersPage(
  List<String> names, {
  String? next,
}) {
  return SearchAllResponse()
    ..users = SearchAllSection(
      items: [for (final name in names) User(id: name, name: name)],
      next: next,
    );
}

SearchAllResponse _channelsPage() {
  return SearchAllResponse()
    ..channels = SearchAllSection(
      items: [
        ChannelState(
          channel: ChannelModel(type: 'messaging', id: 'design', extraData: const {'name': 'Design'}),
        ),
      ],
    );
}
