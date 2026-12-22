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
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(_wrap(client, _anchor(_controller(client))));

    tester.semantics.tap(find.semantics.byLabel('Search'));
    tester.semantics.tap(find.semantics.byLabel('Search'));
    await tester.pumpAndSettle();

    expect(find.byType(StreamUnifiedSearchView, skipOffstage: false), findsOneWidget);
    semantics.dispose();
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
    await tester.pumpWidget(_wrap(client, _anchor(_controller(client))));

    await _open(tester);
    await tester.pumpWidget(_wrap(client, const SizedBox()));
    await _close(tester);

    expect(find.byType(StreamUnifiedSearchView), findsNothing);
  });

  testWidgets('opens on the text of its search controller', (tester) async {
    final client = _client();
    final controller = _controller(client, text: 'mateo');
    await tester.pumpWidget(_wrap(client, _anchor(controller)));

    await _open(tester);

    expect(find.descendant(of: _searchView(), matching: find.widgetWithText(TextField, 'mateo')), findsOneWidget);
  });

  testWidgets('does not dispose its search controller', (tester) async {
    final client = _client();
    final controller = _controller(client);
    await tester.pumpWidget(_wrap(client, _anchor(controller)));

    await tester.pumpWidget(const SizedBox());
    controller.text = 'mateo';
    await tester.pump(const Duration(milliseconds: 500));

    expect(controller.value.text, 'mateo');
  });

  testWidgets('goes back from see all to the search', (tester) async {
    final client = _client(
      SearchAllResponse()
        ..channels = SearchAllSection(
          items: [
            for (final name in ['A', 'B', 'C', 'D'])
              ChannelState(
                channel: ChannelModel(type: 'messaging', id: name, extraData: {'name': name}),
              ),
          ],
        ),
    );
    await tester.pumpWidget(_wrap(client, _anchor(_controller(client, text: 'mateo'))));

    await _open(tester);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    expect(find.byType(StreamUnifiedSearchSectionView), findsNothing);
    expect(_searchView(), findsOneWidget);
  });

  testWidgets('passes a tapped see all to onSeeAllTap', (tester) async {
    final client = _client(
      SearchAllResponse()
        ..channels = SearchAllSection(
          items: [
            for (final name in ['A', 'B', 'C', 'D'])
              ChannelState(
                channel: ChannelModel(type: 'messaging', id: name, extraData: {'name': name}),
              ),
          ],
        ),
    );
    StreamUnifiedSearchSeeAllTapDetails? tapped;
    final anchor = StreamUnifiedSearchAnchor.bar(
      searchController: _controller(client, text: 'mateo'),
      onSeeAllTap: (_, details) {
        tapped = details;
        return true;
      },
    );
    await tester.pumpWidget(_wrap(client, anchor));

    await _open(tester);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();

    expect(tapped?.section, SearchAllEntity.channels);
  });

  testWidgets('shows as many results per section as viewPreviewItemCount', (tester) async {
    final client = _client(
      SearchAllResponse()
        ..channels = SearchAllSection(
          items: [
            for (final name in ['A', 'B', 'C', 'D'])
              ChannelState(
                channel: ChannelModel(type: 'messaging', id: name, extraData: {'name': name}),
              ),
          ],
        ),
    );
    final anchor = StreamUnifiedSearchAnchor.bar(
      searchController: _controller(client, text: 'mateo'),
      viewPreviewItemCount: 4,
    );
    await tester.pumpWidget(_wrap(client, anchor));

    await _open(tester);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    expect(find.text('D'), findsOneWidget);
    expect(find.text('See all'), findsNothing);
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
StreamUnifiedSearchController _controller(MockClient client, {String? text}) {
  final controller = StreamUnifiedSearchController(client: client, text: text);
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

Widget _wrap(MockClient client, Widget child) {
  return MaterialApp(
    builder: (context, app) => StreamChat(client: client, child: app),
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
