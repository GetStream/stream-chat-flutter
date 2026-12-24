import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';

void main() {
  setUpAll(() {
    registerFallbackValue(const SearchAllQuery(text: 'fallback'));
  });

  testWidgets('opens the search view when tapped', (tester) async {
    final client = _client();
    await tester.pumpWidget(_wrap(client, _anchor(_controller(client))));

    await tester.tap(find.byType(StreamUnifiedSearchAnchor));
    await tester.pumpAndSettle();

    expect(find.byType(StreamUnifiedSearchView), findsOneWidget);
  });

  testWidgets('opens one search view when activated twice', (tester) async {
    final client = _client();
    await tester.pumpWidget(_wrap(client, _anchor(_controller(client))));

    tester.semantics.tap(find.semantics.byLabel('Search'));
    tester.semantics.tap(find.semantics.byLabel('Search'));
    await tester.pumpAndSettle();

    expect(find.byType(StreamUnifiedSearchView, skipOffstage: false), findsOneWidget);
  });

  testWidgets('says when the search view opens and closes', (tester) async {
    final client = _client();
    final events = <String>[];
    final anchor = _anchor(
      _controller(client),
      viewOnOpen: () => events.add('open'),
      viewOnClose: () => events.add('close'),
    );
    await tester.pumpWidget(_wrap(client, anchor));

    await _open(tester);
    await _close(tester);

    expect(events, ['open', 'close']);
  });

  testWidgets('keeps the search between openings', (tester) async {
    final client = _client();
    await tester.pumpWidget(_wrap(client, _anchor(_controller(client))));

    await _open(tester);
    await tester.enterText(_searchField(), 'mateo');
    await _close(tester);
    await _open(tester);

    expect(find.descendant(of: _searchView(), matching: find.widgetWithText(TextField, 'mateo')), findsOneWidget);
  });

  testWidgets('closes without overflowing while the text is over the limit', (tester) async {
    final client = _client();
    await tester.pumpWidget(_wrap(client, _anchor(_controller(client))));

    await _open(tester);
    await tester.enterText(_searchField(), 'a' * 81);
    await _close(tester);

    expect(tester.takeException(), isNull);
  });

  testWidgets('shows only its hint once the search screen closes', (tester) async {
    final client = _client();
    await tester.pumpWidget(_wrap(client, _anchor(_controller(client))));

    await _open(tester);
    await tester.enterText(_searchField(), 'mateo');
    await _close(tester);

    expect(find.text('mateo'), findsNothing);
    expect(find.text('Search'), findsOneWidget);
  });

  testWidgets('closes the search screen after the anchor is gone', (tester) async {
    final client = _client();
    var closed = false;
    final anchor = _anchor(_controller(client), viewOnClose: () => closed = true);
    await tester.pumpWidget(_wrap(client, anchor));

    await _open(tester);
    await tester.pumpWidget(_wrap(client, const SizedBox()));
    await _close(tester);

    expect(find.byType(StreamUnifiedSearchView), findsNothing);
    expect(closed, isFalse);
  });

  testWidgets('opens on the query of its search controller', (tester) async {
    final client = _client();
    final controller = _controller(client, query: 'mateo');
    await tester.pumpWidget(_wrap(client, _anchor(controller)));

    await _open(tester);

    expect(find.descendant(of: _searchView(), matching: find.widgetWithText(TextField, 'mateo')), findsOneWidget);
  });

  testWidgets('does not dispose its search controller', (tester) async {
    final client = _client();
    final controller = _controller(client);
    await tester.pumpWidget(_wrap(client, _anchor(controller)));

    await tester.pumpWidget(const SizedBox());
    controller.search('mateo');
    await tester.pump(const Duration(milliseconds: 500));

    expect(controller.value.query, 'mateo');
  });

  testWidgets('passes a tapped see all to onSeeAllTap', (tester) async {
    final client = _client(_fourChannels());
    StreamUnifiedSearchSeeAllTapDetails? tapped;
    final anchor = StreamUnifiedSearchAnchor.bar(
      searchController: _controller(client, query: 'mateo'),
      onSeeAllTap: (_, details) => tapped = details,
    );
    await tester.pumpWidget(_wrap(client, anchor));

    await _openResults(tester);
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();

    expect(tapped?.section, SearchAllEntity.channels);
  });

  testWidgets('shows as many results per section as viewPreviewItemCount', (tester) async {
    final client = _client(_fourChannels());
    final anchor = StreamUnifiedSearchAnchor.bar(
      searchController: _controller(client, query: 'mateo'),
      viewPreviewItemCount: 4,
    );
    await tester.pumpWidget(_wrap(client, anchor));

    await _openResults(tester);

    expect(find.text('D'), findsOneWidget);
  });

  testWidgets('opens the keyboard with the search view', (tester) async {
    final client = _client();
    await tester.pumpWidget(_wrap(client, _anchor(_controller(client))));

    await _open(tester);

    expect(tester.testTextInput.isVisible, isTrue);
  });

  testWidgets('leaves the keyboard closed when viewAutofocus is false', (tester) async {
    final client = _client();
    final anchor = StreamUnifiedSearchAnchor.bar(
      searchController: _controller(client),
      viewAutofocus: false,
    );
    await tester.pumpWidget(_wrap(client, anchor));

    await _open(tester);

    expect(tester.testTextInput.isVisible, isFalse);
  });

  testWidgets('opens the search view from the widget of its builder', (tester) async {
    final client = _client();
    final controller = _controller(client, query: 'mateo');
    final anchor = StreamUnifiedSearchAnchor(
      searchController: controller,
      builder: (context, props) => TextButton(
        onPressed: props.openView,
        child: Text('Search for ${props.controller.value.query}'),
      ),
    );
    await tester.pumpWidget(_wrap(client, anchor));

    await tester.tap(find.text('Search for mateo'));
    await tester.pumpAndSettle();

    expect(_searchView(), findsOneWidget);
  });

  testWidgets('shows barHintText in its bar', (tester) async {
    final client = _client();
    final anchor = StreamUnifiedSearchAnchor.bar(
      searchController: _controller(client),
      barHintText: 'Search chats',
    );
    await tester.pumpWidget(_wrap(client, anchor));

    expect(find.text('Search chats'), findsOneWidget);
  });

  testWidgets('announces barHintText to screen readers', (tester) async {
    final client = _client();
    final anchor = StreamUnifiedSearchAnchor.bar(
      searchController: _controller(client),
      barHintText: 'Search chats',
    );
    await tester.pumpWidget(_wrap(client, anchor));

    expect(find.semantics.byLabel('Search chats'), findsOne);
    expect(find.semantics.byLabel('Search'), findsNothing);
  });

  testWidgets('passes a tapped channel to onChannelTap', (tester) async {
    final client = _client(_fourChannels());
    final channel = MockChannel();
    when(() => client.channel('messaging', id: 'A')).thenReturn(channel);
    StreamUnifiedSearchChannelTapDetails? opened;
    final anchor = StreamUnifiedSearchAnchor.bar(
      searchController: _controller(client, query: 'mateo'),
      onChannelTap: (_, details) => opened = details,
    );
    await tester.pumpWidget(_wrap(client, anchor));

    await _openResults(tester);
    await tester.tap(find.text('A'));

    expect(opened?.channel, channel);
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
    StreamUnifiedSearchMessageTapDetails? opened;
    final anchor = StreamUnifiedSearchAnchor.bar(
      searchController: _controller(client, query: 'mateo'),
      onMessageTap: (_, details) => opened = details,
    );
    await tester.pumpWidget(_wrap(client, anchor));

    await _openResults(tester);
    await tester.tap(find.text('The deck', findRichText: true));

    expect(opened?.message.id, 'deck');
  });

  testWidgets('passes a tapped person to onUserTap', (tester) async {
    final client = _client(
      SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        ),
    );
    final controller = StreamUnifiedSearchController(
      client: client,
      options: const StreamUnifiedSearchOptions(sections: {.users}),
    )..search('mateo');
    addTearDown(controller.dispose);
    StreamUnifiedSearchUserTapDetails? picked;
    final anchor = StreamUnifiedSearchAnchor.bar(
      searchController: controller,
      onUserTap: (_, details) => picked = details,
    );
    await tester.pumpWidget(_wrap(client, anchor));

    await _openResults(tester);
    await tester.tap(find.text('Mateo'));

    expect(picked?.user.id, 'mateo');
  });

  testWidgets('grows the search view from its start edge in right-to-left layouts', (tester) async {
    final client = _client();
    await tester.pumpWidget(
      _wrap(
        client,
        Padding(padding: const .all(16), child: _anchor(_controller(client))),
        textDirection: .rtl,
      ),
    );

    await tester.tap(find.byType(StreamUnifiedSearchAnchor));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    final box = find.ancestor(of: _searchView(), matching: find.byType(OverflowBox)).first;
    expect(tester.getSize(box).width, lessThan(tester.getSize(_searchView()).width));
    expect(tester.getTopRight(_searchView()), tester.getTopRight(box));
  });

  testWidgets('shows its bar again once the search screen closes', (tester) async {
    final client = _client();
    await tester.pumpWidget(_wrap(client, _anchor(_controller(client))));

    await _open(tester);
    await _close(tester);

    final bar = find.descendant(
      of: find.byType(StreamUnifiedSearchAnchor),
      matching: find.byType(AnimatedOpacity),
    );
    expect(tester.widgetList<AnimatedOpacity>(bar).first.opacity, 1);
  });
}

MockClient _client([SearchAllResponse? response]) {
  final client = MockClient();
  final clientState = client.state;
  when(() => clientState.currentUser).thenReturn(OwnUser(id: 'me', name: 'Me'));
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'me', name: 'Me')));
  when(
    () => client.searchAll(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => response ?? SearchAllResponse());
  return client;
}

// A search controller that is disposed when the test ends.
StreamUnifiedSearchController _controller(
  MockClient client, {
  String? query,
}) {
  final controller = StreamUnifiedSearchController(client: client);
  if (query != null) controller.search(query);
  addTearDown(controller.dispose);
  return controller;
}

StreamUnifiedSearchAnchor _anchor(
  StreamUnifiedSearchController searchController, {
  VoidCallback? viewOnOpen,
  VoidCallback? viewOnClose,
}) {
  return StreamUnifiedSearchAnchor.bar(
    searchController: searchController,
    viewOnOpen: viewOnOpen,
    viewOnClose: viewOnClose,
  );
}

Widget _wrap(
  MockClient client,
  Widget child, {
  TextDirection textDirection = .ltr,
}) {
  return MaterialApp(
    builder: (context, app) => Directionality(
      textDirection: textDirection,
      child: StreamChat(client: client, child: app),
    ),
    home: Scaffold(body: child),
  );
}

Future<void> _open(WidgetTester tester) async {
  await tester.tap(find.byType(StreamUnifiedSearchAnchor));
  await tester.pumpAndSettle();
}

Future<void> _close(WidgetTester tester) async {
  await tester.tap(find.byTooltip('Back'));
  await tester.pumpAndSettle();
}

// The search screen, and the text field in it.
Finder _searchView() => find.byType(StreamUnifiedSearchView);
Finder _searchField() => find.descendant(of: _searchView(), matching: find.byType(TextField));

// Opens the search screen and waits for its results.
Future<void> _openResults(WidgetTester tester) async {
  await _open(tester);
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pumpAndSettle();
}

// Four channel results, one more than a section shows before "see all".
SearchAllResponse _fourChannels() {
  return SearchAllResponse()
    ..channels = SearchAllSection(
      items: [
        for (final name in ['A', 'B', 'C', 'D'])
          ChannelState(
            channel: ChannelModel(type: 'messaging', id: name, extraData: {'name': name}),
          ),
      ],
    );
}
