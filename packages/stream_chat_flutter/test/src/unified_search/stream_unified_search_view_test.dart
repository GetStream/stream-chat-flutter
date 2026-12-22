import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';

void main() {
  setUpAll(() {
    registerFallbackValue(const SearchAllQuery(text: 'fallback'));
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

  testWidgets('shows people, channels and messages in that order', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()
        ..messages = SearchAllSection(items: [_message('Mateo shared the deck')])
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        )
        ..channels = SearchAllSection(items: [_channelState('general', 'General')]),
    );
    const options = StreamUnifiedSearchOptions(
      sections: {.messages, .channels, .users},
    );
    await tester.pumpWidget(_wrap(client, _view(client, options: options)));

    await _search(tester, 'mateo');

    final people = tester.getTopLeft(find.text('People')).dy;
    final channels = tester.getTopLeft(find.text('Channels')).dy;
    final messages = tester.getTopLeft(find.text('Messages')).dy;
    expect(people, lessThan(channels));
    expect(channels, lessThan(messages));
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
    const unsupported = SearchAllSectionError(code: .unsupported);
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
    const timeout = SearchAllSectionError(code: .backendTimeout);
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
    const timeout = SearchAllSectionError(code: .backendTimeout);
    final client = _client(
      (_) async => SearchAllResponse()
        ..channels = SearchAllSection(items: [_channelState('a', 'A')])
        ..messages = const SearchAllSection(error: timeout),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');

    expect(find.text('A'), findsOneWidget);
  });

  testWidgets('shows placeholders for a section while it is searched again', (tester) async {
    const timeout = SearchAllSectionError(code: .backendTimeout);
    final retried = Completer<SearchAllResponse>();
    final client = _client((query) {
      if (query.entities?.length == 1) return retried.future;
      return Future.value(
        SearchAllResponse()
          ..channels = SearchAllSection(items: [_channelState('a', 'A')])
          ..messages = const SearchAllSection(error: timeout),
      );
    });
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');
    await tester.tap(find.text('Try Again'));
    await tester.pump();

    expect(find.text("Couldn't load messages"), findsNothing);
    expect(find.byType(StreamSkeletonLoading), findsWidgets);
  });

  testWidgets('says the search failed when every section fails', (tester) async {
    const timeout = SearchAllSectionError(code: .backendTimeout);
    final client = _client(
      (_) async => SearchAllResponse()
        ..channels = const SearchAllSection(error: timeout)
        ..messages = const SearchAllSection(error: timeout),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');

    expect(find.text("Couldn't load results"), findsOneWidget);
  });

  testWidgets('shows a matched word in bold whatever its accents', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()..messages = SearchAllSection(items: [_message('Je vais éditer ce message')]),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'Editer');

    expect(_boldSpan('éditer'), findsOneWidget);
  });

  testWidgets('shows a matched word in bold when the search has punctuation', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()..messages = SearchAllSection(items: [_message('Ask Mateo today')]),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, '@mateo');

    expect(_boldSpan('Mateo'), findsOneWidget);
  });

  testWidgets('does not bold a word for the end of a contraction', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()..messages = SearchAllSection(items: [_message("I don't have time today")]),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, "don't");

    expect(_boldSpan('don'), findsOneWidget);
    expect(_boldSpan('time'), findsNothing);
  });

  testWidgets('does not bold a word that only contains the search', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()..messages = SearchAllSection(items: [_message('An unedited draft')]),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'edit');

    expect(_boldSpan('unedited'), findsNothing);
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

  testWidgets('warns when the search is longer than 80 characters', (tester) async {
    final client = _client((_) async => SearchAllResponse());
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'a' * 81);

    expect(find.text('Searches can be up to 80 characters'), findsOneWidget);
  });

  testWidgets('warns when the emoji of the search take more than 80 code points', (tester) async {
    final client = _client((_) async => SearchAllResponse());
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, '👋🏽' * 41);

    expect(find.text('Searches can be up to 80 characters'), findsOneWidget);
  });

  testWidgets('does not warn when the search is exactly 80 characters', (tester) async {
    final client = _client((_) async => SearchAllResponse());
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'a' * 80);

    expect(find.text('Searches can be up to 80 characters'), findsNothing);
  });

  testWidgets('passes a tapped channel to onChannelTap', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()..channels = SearchAllSection(items: [_channelState('general', 'General')]),
    );
    final general = MockChannel();
    when(() => client.channel('messaging', id: 'general')).thenReturn(general);
    StreamUnifiedSearchChannelTapDetails? opened;
    await tester.pumpWidget(_wrap(client, _view(client, onChannelTap: (_, details) => opened = details)));

    await _search(tester, 'gen');
    await tester.tap(find.text('General'));

    expect(opened?.channel, general);
  });

  testWidgets('passes a tapped message to onMessageTap', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()..messages = SearchAllSection(items: [_message('Mateo shared the deck')]),
    );
    StreamUnifiedSearchMessageTapDetails? opened;
    await tester.pumpWidget(_wrap(client, _view(client, onMessageTap: (_, details) => opened = details)));

    await _search(tester, 'mateo');
    await tester.tap(find.textContaining('shared the deck', findRichText: true));

    expect(opened?.message.text, 'Mateo shared the deck');
    verify(() => client.channel('messaging', id: 'general')).called(1);
  });

  testWidgets('shows every result of a section on see all', (tester) async {
    final client = _client((_) async => SearchAllResponse()..channels = _fourChannels());
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();

    expect(find.text('D'), findsOneWidget);
  });

  testWidgets('names its section in the see all link for screen readers', (tester) async {
    final client = _client((_) async => SearchAllResponse()..channels = _fourChannels());
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');

    expect(find.bySemanticsLabel('See all Channels'), findsOneWidget);
  });

  testWidgets('passes a channel tapped on see all to onChannelTap', (tester) async {
    final client = _client((_) async => SearchAllResponse()..channels = _fourChannels());
    final channel = MockChannel();
    when(() => client.channel('messaging', id: 'D')).thenReturn(channel);
    StreamUnifiedSearchChannelTapDetails? opened;
    await tester.pumpWidget(_wrap(client, _view(client, onChannelTap: (_, details) => opened = details)));

    await _search(tester, 'mateo');
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('D'));

    expect(opened?.channel, channel);
  });

  testWidgets('does not offer to try a section again when that cannot succeed', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()
        ..channels = _fourChannels()
        ..messages = const SearchAllSection(error: SearchAllSectionError(code: .internalError)),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');

    expect(find.text("Couldn't load messages"), findsOneWidget);
    expect(find.text('Try Again'), findsNothing);
  });

  testWidgets('goes back from see all to every section', (tester) async {
    final client = _client((_) async => SearchAllResponse()..channels = _fourChannels());
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    expect(find.byType(StreamUnifiedSearchSectionView), findsNothing);
    expect(find.text('A'), findsOneWidget);
  });

  testWidgets('passes a tapped person to onUserTap', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        ),
    );
    StreamUnifiedSearchUserTapDetails? picked;
    const options = StreamUnifiedSearchOptions(sections: {.users});
    await tester.pumpWidget(
      _wrap(client, _view(client, options: options, onUserTap: (_, details) => picked = details)),
    );

    await _search(tester, 'mateo');
    await tester.tap(find.text('Mateo'));

    expect(picked?.user.id, 'mateo');
  });

  testWidgets('cannot pick a channel without onChannelTap', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()..channels = SearchAllSection(items: [_channelState('general', 'General')]),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'gen');

    final tile = tester.widget<StreamChannelListTile>(find.widgetWithText(StreamChannelListTile, 'General'));
    expect(tile.onTap, isNull);
  });

  testWidgets('cannot pick a message without onMessageTap', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()..messages = SearchAllSection(items: [_message('Mateo shared the deck')]),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');

    final row = find.ancestor(
      of: find.textContaining('shared the deck', findRichText: true),
      matching: find.byType(StreamChannelListTile),
    );
    expect(tester.widget<StreamChannelListTile>(row).onTap, isNull);
  });

  testWidgets('cannot pick a person without onUserTap', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        ),
    );
    const options = StreamUnifiedSearchOptions(sections: {.users});
    await tester.pumpWidget(_wrap(client, _view(client, options: options)));

    await _search(tester, 'mateo');

    final tile = tester.widget<StreamListTile>(find.widgetWithText(StreamListTile, 'Mateo'));
    expect(tile.props.onTap, isNull);
  });

  testWidgets('cannot pick the current user', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'me', name: 'Me')],
        ),
    );
    StreamUnifiedSearchUserTapDetails? picked;
    const options = StreamUnifiedSearchOptions(sections: {.users});
    await tester.pumpWidget(
      _wrap(client, _view(client, options: options, onUserTap: (_, details) => picked = details)),
    );

    await _search(tester, 'me');
    await tester.tap(find.text('Me'));

    expect(picked, isNull);
  });

  testWidgets('shows only the first few results of each section', (tester) async {
    final client = _client((_) async => SearchAllResponse()..channels = _fourChannels());
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');

    expect(find.text('C'), findsOneWidget);
    expect(find.text('D'), findsNothing);
  });

  testWidgets('searches a failed section again when trying again', (tester) async {
    const timeout = SearchAllSectionError(code: .backendTimeout);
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

  testWidgets('keeps the title of a section in view while its results scroll', (tester) async {
    tester.view.physicalSize = const Size(400, 400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final client = _client(
      (_) async => SearchAllResponse()
        ..channels = SearchAllSection(
          items: [
            for (final name in ['A', 'B', 'C']) _channelState(name, name),
          ],
        )
        ..messages = SearchAllSection(items: [_message('one'), _message('two'), _message('three')]),
    );
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');
    final titleTop = tester.getTopLeft(find.text('Channels')).dy;
    final rowTop = tester.getTopLeft(find.text('A')).dy;
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -60));
    await tester.pump();

    expect(tester.getTopLeft(find.text('A')).dy, lessThan(rowTop));
    expect(tester.getTopLeft(find.text('Channels')).dy, titleTop);
  });

  testWidgets('shows the section titles while searching', (tester) async {
    final response = Completer<SearchAllResponse>();
    final client = _client((_) => response.future);
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');

    expect(find.text('Channels'), findsOneWidget);
  });

  testWidgets('passes a tapped see all to onSeeAllTap instead of opening it', (tester) async {
    final client = _client((_) async => SearchAllResponse()..channels = _fourChannels());
    StreamUnifiedSearchSeeAllTapDetails? tapped;
    await tester.pumpWidget(
      _wrap(
        client,
        _view(
          client,
          onSeeAllTap: (_, details) {
            tapped = details;
            return true;
          },
        ),
      ),
    );

    await _search(tester, 'mateo');
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();

    expect(tapped?.section, SearchAllEntity.channels);
    expect(find.byType(StreamUnifiedSearchSectionView), findsNothing);
  });

  testWidgets('opens a section on see all when onSeeAllTap does not handle it', (tester) async {
    final client = _client((_) async => SearchAllResponse()..channels = _fourChannels());
    await tester.pumpWidget(_wrap(client, _view(client, onSeeAllTap: (_, _) => false)));

    await _search(tester, 'mateo');
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();

    expect(find.byType(StreamUnifiedSearchSectionView), findsOneWidget);
  });

  testWidgets('draws user rows with a registered builder', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        ),
    );
    const options = StreamUnifiedSearchOptions(sections: {.users});
    await tester.pumpWidget(
      _wrap(
        client,
        _view(client, options: options),
        builders: streamChatComponentBuilders(
          unifiedSearchUserItem: (context, props) => Text('User ${props.user.id}'),
        ),
      ),
    );

    await _search(tester, 'mateo');

    expect(find.text('User mateo'), findsOneWidget);
  });

  testWidgets('draws channel rows with a registered builder', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()..channels = SearchAllSection(items: [_channelState('general', 'General')]),
    );
    await tester.pumpWidget(
      _wrap(
        client,
        _view(client),
        builders: streamChatComponentBuilders(
          unifiedSearchChannelItem: (context, props) => Text('Channel ${props.channelState.channel?.id}'),
        ),
      ),
    );

    await _search(tester, 'gen');

    expect(find.text('Channel general'), findsOneWidget);
  });

  testWidgets('draws message rows with a registered builder', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()..messages = SearchAllSection(items: [_message('Mateo shared the deck')]),
    );
    await tester.pumpWidget(
      _wrap(
        client,
        _view(client),
        builders: streamChatComponentBuilders(
          unifiedSearchMessageItem: (context, props) => Text('Message ${props.message.text}'),
        ),
      ),
    );

    await _search(tester, 'mateo');

    expect(find.text('Message Mateo shared the deck'), findsOneWidget);
  });

  testWidgets('keeps the tap of a row drawn by a registered builder', (tester) async {
    final client = _client(
      (_) async => SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        ),
    );
    StreamUnifiedSearchUserTapDetails? picked;
    const options = StreamUnifiedSearchOptions(sections: {.users});
    await tester.pumpWidget(
      _wrap(
        client,
        _view(client, options: options, onUserTap: (_, details) => picked = details),
        builders: streamChatComponentBuilders(
          unifiedSearchUserItem: (context, props) => TextButton(
            onPressed: props.onTap,
            child: Text('User ${props.user.id}'),
          ),
        ),
      ),
    );

    await _search(tester, 'mateo');
    await tester.tap(find.text('User mateo'));

    expect(picked?.user.id, 'mateo');
  });

  testWidgets('draws see all rows with a registered builder', (tester) async {
    final client = _client((_) async => SearchAllResponse()..channels = _fourChannels());
    await tester.pumpWidget(
      _wrap(
        client,
        _view(client),
        builders: streamChatComponentBuilders(
          unifiedSearchChannelItem: (context, props) => Text('Channel ${props.channelState.channel?.id}'),
        ),
      ),
    );

    await _search(tester, 'mateo');
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();

    expect(find.text('Channel D'), findsOneWidget);
  });

  testWidgets('stops loading a section once its screen is closed', (tester) async {
    CancelToken? nextPageToken;
    final client = _client((_) async => SearchAllResponse());
    when(() => client.searchAll(any(), cancelToken: any(named: 'cancelToken'))).thenAnswer((invocation) {
      final query = invocation.positionalArguments.single as SearchAllQuery;
      if (query.next == null) {
        return Future.value(SearchAllResponse()..channels = _fourChannels(next: 'page-2'));
      }
      nextPageToken = invocation.namedArguments[#cancelToken] as CancelToken?;
      return Completer<SearchAllResponse>().future;
    });
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');
    await tester.tap(find.text('See all'));
    // The next page never arrives, so its spinner keeps the screen animating.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.byTooltip('Back'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(nextPageToken?.isCancelled, isTrue);
  });

  testWidgets('names the searched text on see all', (tester) async {
    final client = _client((_) async => SearchAllResponse()..channels = _fourChannels());
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();

    expect(find.text('Results for "mateo"'), findsOneWidget);
  });

  testWidgets('goes back from see all to every section on a system back', (tester) async {
    final client = _client((_) async => SearchAllResponse()..channels = _fourChannels());
    await tester.pumpWidget(_wrap(client, _view(client)));

    await _search(tester, 'mateo');
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.byType(StreamSearchInput), findsOneWidget);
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
  StreamUnifiedSearchChannelTapCallback? onChannelTap,
  StreamUnifiedSearchMessageTapCallback? onMessageTap,
  StreamUnifiedSearchUserTapCallback? onUserTap,
  StreamUnifiedSearchSeeAllTapCallback? onSeeAllTap,
}) {
  return _ControllerHost(
    client: client,
    options: options,
    builder: (controller) => StreamUnifiedSearchView(
      controller: controller,
      onChannelTap: onChannelTap,
      onMessageTap: onMessageTap,
      onUserTap: onUserTap,
      onSeeAllTap: onSeeAllTap,
    ),
  );
}

// Puts [child] in an app whose every screen has [client] and [builders], as
// the screens pushed from it need.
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
    home: Scaffold(body: child),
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

// A text that shows [text] as one of its spans, in the weight of a match.
Finder _boldSpan(String text) {
  return find.byWidgetPredicate((widget) {
    if (widget is! RichText) return false;
    var found = false;
    widget.text.visitChildren((span) {
      found = span is TextSpan && span.text == text && span.style?.fontWeight == .w600;
      return !found;
    });
    return found;
  });
}

// Four channel results, one more than a section shows before "see all".
SearchAllSection<ChannelState> _fourChannels({String? next}) {
  return SearchAllSection(
    items: [
      for (final name in ['A', 'B', 'C', 'D']) _channelState(name, name),
    ],
    next: next,
  );
}
