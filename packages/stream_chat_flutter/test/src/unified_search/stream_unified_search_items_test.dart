import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';

void main() {
  testWidgets('a user row shows the username', (tester) async {
    final user = User(id: 'mateo-1', name: 'Mateo', extraData: const {'username': 'mateo'});

    await tester.pumpWidget(_wrap(StreamUnifiedSearchUserItem(user: user)));

    expect(find.text('@mateo'), findsOneWidget);
  });

  testWidgets('a user row shows the ID of a user without a username', (tester) async {
    await tester.pumpWidget(
      _wrap(
        StreamUnifiedSearchUserItem(
          user: User(id: 'mateo-1', name: 'Mateo'),
        ),
      ),
    );

    expect(find.text('@mateo-1'), findsOneWidget);
  });

  testWidgets('a channel row shows how many members a group has', (tester) async {
    final channelState = ChannelState(
      channel: ChannelModel(type: 'messaging', id: 'general', extraData: const {'name': 'General'}, memberCount: 3),
    );

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(channelState: channelState)));

    expect(find.text('3 Members'), findsOneWidget);
  });

  testWidgets('a channel row names a direct conversation after the other member', (tester) async {
    final channelState = ChannelState(channel: _direct, members: _directMembers);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(channelState: channelState)));

    expect(find.text('Mateo'), findsOneWidget);
    expect(find.text('Direct message'), findsOneWidget);
  });

  testWidgets('a message row names the sender and the group', (tester) async {
    await tester.pumpWidget(
      _wrap(
        StreamUnifiedSearchMessageItem(
          message: Message(
            text: 'The deck',
            user: User(id: 'mateo', name: 'Mateo'),
          ),
          channel: _general,
        ),
      ),
    );

    expect(find.text('Mateo · General', findRichText: true), findsOneWidget);
  });

  testWidgets('a message row names the current user "You"', (tester) async {
    await tester.pumpWidget(
      _wrap(
        StreamUnifiedSearchMessageItem(
          message: Message(
            text: 'The deck',
            user: User(id: 'me', name: 'Me'),
          ),
          channel: _general,
        ),
      ),
    );

    expect(find.text('You · General', findRichText: true), findsOneWidget);
  });

  testWidgets('a message row leaves out the name of a direct conversation', (tester) async {
    await tester.pumpWidget(
      _wrap(
        StreamUnifiedSearchMessageItem(
          message: Message(
            text: 'The deck',
            user: User(id: 'me', name: 'Me'),
          ),
          channel: _direct,
        ),
      ),
    );

    expect(find.text('You', findRichText: true), findsOneWidget);
  });

  testWidgets('a system message row shows the channel in place of a sender', (tester) async {
    await tester.pumpWidget(
      _wrap(
        StreamUnifiedSearchMessageItem(
          message: Message(text: 'Mateo joined', type: MessageType.system),
          channel: _general,
        ),
      ),
    );

    expect(find.text('General', findRichText: true), findsOneWidget);
  });
}

final _general = ChannelModel(
  type: 'messaging',
  id: 'general',
  extraData: const {'name': 'General'},
  memberCount: 3,
);

final _direct = ChannelModel(type: 'messaging', id: '!members-1', memberCount: 2);

final _directMembers = [
  Member(
    user: User(id: 'me', name: 'Me'),
  ),
  Member(
    user: User(id: 'mateo', name: 'Mateo'),
  ),
];

Widget _wrap(Widget child) {
  final client = MockClient();
  final clientState = client.state;
  when(() => clientState.currentUser).thenReturn(OwnUser(id: 'me', name: 'Me'));
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'me', name: 'Me')));
  return MaterialApp(
    builder: (context, app) => StreamChat(client: client, child: app),
    home: Scaffold(body: child),
  );
}
