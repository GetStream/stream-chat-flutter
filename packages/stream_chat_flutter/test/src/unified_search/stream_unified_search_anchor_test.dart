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
    await tester.pumpWidget(_wrap(client, _anchor()));

    await tester.tap(find.byType(StreamUnifiedSearchAnchor));
    await tester.pumpAndSettle();

    expect(find.byType(StreamUnifiedSearchView), findsOneWidget);
  });

  testWidgets('opens one search view when activated twice', (tester) async {
    final client = _client();
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(_wrap(client, _anchor()));

    tester.semantics.tap(find.semantics.byLabel('Search'));
    tester.semantics.tap(find.semantics.byLabel('Search'));
    await tester.pumpAndSettle();

    expect(find.byType(StreamUnifiedSearchView, skipOffstage: false), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('says when the search view opens and closes', (tester) async {
    final client = _client();
    final events = <String>[];
    final anchor = _anchor(viewOnOpen: () => events.add('open'), viewOnClose: () => events.add('close'));
    await tester.pumpWidget(_wrap(client, anchor));

    await _open(tester);
    await _close(tester);

    expect(events, ['open', 'close']);
  });

  testWidgets('keeps the search between openings', (tester) async {
    final client = _client();
    await tester.pumpWidget(_wrap(client, _anchor()));

    await _open(tester);
    await tester.enterText(find.byType(TextField), 'mateo');
    await _close(tester);
    await _open(tester);

    expect(find.widgetWithText(TextField, 'mateo'), findsOneWidget);
  });

  testWidgets('searches with a search controller it is given', (tester) async {
    final client = _client();
    final controller = StreamUnifiedSearchController(client: client, text: 'mateo');
    addTearDown(controller.dispose);
    await tester.pumpWidget(_wrap(client, _anchor(searchController: controller)));

    await _open(tester);

    expect(find.widgetWithText(TextField, 'mateo'), findsOneWidget);
  });

  testWidgets('does not dispose a search controller it is given', (tester) async {
    final client = _client();
    final controller = StreamUnifiedSearchController(client: client);
    addTearDown(controller.dispose);
    await tester.pumpWidget(_wrap(client, _anchor(searchController: controller)));

    await tester.pumpWidget(const SizedBox());
    controller.text = 'mateo';
    await tester.pump(const Duration(milliseconds: 500));

    expect(controller.value.text, 'mateo');
  });

  testWidgets('searches with options that changed while the view was open', (tester) async {
    final queries = <SearchAllQuery>[];
    final client = _client(queries);
    const users = StreamUnifiedSearchOptions(sections: [SearchAllEntity.users]);
    await tester.pumpWidget(_wrap(client, _anchor()));

    await _open(tester);
    await tester.pumpWidget(_wrap(client, _anchor(options: users)));
    await _close(tester);
    await _open(tester);
    await tester.enterText(find.byType(TextField), 'mateo');
    await tester.pump(const Duration(milliseconds: 500));

    expect(queries.last.entities, {SearchAllEntity.users});
  });
}

MockClient _client([List<SearchAllQuery>? queries]) {
  final client = MockClient();
  final clientState = client.state;
  when(() => clientState.currentUser).thenReturn(OwnUser(id: 'me', name: 'Me'));
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'me', name: 'Me')));
  when(() => client.searchAll(any(), cancelToken: any(named: 'cancelToken'))).thenAnswer((invocation) async {
    queries?.add(invocation.positionalArguments.single as SearchAllQuery);
    return SearchAllResponse();
  });
  return client;
}

StreamUnifiedSearchAnchor _anchor({
  StreamUnifiedSearchController? searchController,
  StreamUnifiedSearchOptions options = const StreamUnifiedSearchOptions(),
  VoidCallback? viewOnOpen,
  VoidCallback? viewOnClose,
}) {
  return StreamUnifiedSearchAnchor.bar(
    onChannelTap: (_, _) {},
    onMessageTap: (_, _) {},
    searchController: searchController,
    options: options,
    viewOnOpen: viewOnOpen,
    viewOnClose: viewOnClose,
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

Future<void> _open(WidgetTester tester) async {
  await tester.tap(find.byType(StreamUnifiedSearchAnchor));
  await tester.pumpAndSettle();
}

Future<void> _close(WidgetTester tester) async {
  await tester.tap(find.byTooltip('Back'));
  await tester.pumpAndSettle();
}
