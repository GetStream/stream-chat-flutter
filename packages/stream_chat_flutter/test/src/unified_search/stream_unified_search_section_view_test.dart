import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';

void main() {
  setUpAll(() {
    registerFallbackValue(const SearchAllQuery(text: 'fallback'));
  });

  testWidgets('names the section and the searched text', (tester) async {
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

  testWidgets('says nothing matched when the section has no results', (tester) async {
    final client = _client(SearchAllResponse()..users = const SearchAllSection());
    final controller = _usersController(client, 'zzz');
    await tester.pumpWidget(_wrap(client, StreamUnifiedSearchSectionView(controller: controller)));
    await tester.pumpAndSettle();

    expect(find.text('No results for "zzz"'), findsOneWidget);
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

// A controller of every user matching [text], disposed when the test ends.
StreamUnifiedSearchSectionController<User> _usersController(MockClient client, String text) {
  final search = StreamUnifiedSearchController(
    client: client,
    options: const StreamUnifiedSearchOptions(sections: {.users}),
    text: text,
  );
  final controller = search.createUsersController();
  search.dispose();
  addTearDown(controller.dispose);
  return controller;
}

Widget _wrap(MockClient client, Widget child) {
  return MaterialApp(
    builder: (context, app) => StreamChat(client: client, child: app),
    home: child,
  );
}
