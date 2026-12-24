import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';

void main() {
  testWidgets('a user row shows the ID of the user', (tester) async {
    await tester.pumpWidget(
      _wrap(
        StreamUnifiedSearchUserItem(
          user: User(id: 'mateo-1', name: 'Mateo'),
          query: '',
        ),
      ),
    );

    expect(find.text('@mateo-1'), findsOneWidget);
  });

  testWidgets('a user row shows that the user is online', (tester) async {
    final user = User(id: 'mateo', name: 'Mateo', online: true);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchUserItem(user: user, query: '')));

    final indicator = tester.widget<StreamOnlineIndicator>(find.byType(StreamOnlineIndicator));
    expect(indicator.props.isOnline, isTrue);
  });

  testWidgets('a channel row shows how many members a group has', (tester) async {
    final channelState = ChannelState(
      channel: ChannelModel(type: 'messaging', id: 'general', extraData: const {'name': 'General'}, memberCount: 3),
    );

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(channelState: channelState, query: '')));

    expect(find.text('3 Members'), findsOneWidget);
  });

  testWidgets('a channel row names a direct conversation after the other member', (tester) async {
    final channelState = ChannelState(channel: _direct, members: _directMembers);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(channelState: channelState, query: '')));

    expect(find.text('Mateo'), findsOneWidget);
    expect(find.text('Direct message'), findsOneWidget);
  });

  testWidgets('a channel row names a group without a name after its loaded members only', (tester) async {
    final members = [
      ..._directMembers,
      Member(
        user: User(id: 'elena', name: 'Elena'),
      ),
      Member(
        user: User(id: 'ana', name: 'Ana'),
      ),
    ];
    final channel = ChannelModel(type: 'messaging', id: '!members-2', memberCount: 9);
    final channelState = ChannelState(channel: channel, members: members);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(channelState: channelState, query: '')));

    expect(find.text('Ana, Elena, Mateo'), findsOneWidget);
  });

  for (final (description, members) in [('missing', null), ('empty', <Member>[])]) {
    testWidgets('a channel row without a name has no title when its members are $description', (tester) async {
      final channelState = ChannelState(channel: _direct, members: members);

      await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(channelState: channelState, query: '')));

      expect(find.text('No title'), findsOneWidget);
    });
  }

  testWidgets('a channel row shows that the other member is online', (tester) async {
    final members = [
      Member(
        user: User(id: 'me', name: 'Me'),
      ),
      Member(
        user: User(id: 'mateo', name: 'Mateo', online: true),
      ),
    ];
    final channelState = ChannelState(channel: _direct, members: members);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(channelState: channelState, query: '')));

    final avatar = tester.widget<StreamUserAvatar>(find.byType(StreamUserAvatar));
    expect(avatar.user.id, 'mateo');
    expect(avatar.showOnlineIndicator, isTrue);
  });

  testWidgets('a channel row shows no online indicator for an offline member', (tester) async {
    final channelState = ChannelState(channel: _direct, members: _directMembers);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(channelState: channelState, query: '')));

    final avatar = tester.widget<StreamUserAvatar>(find.byType(StreamUserAvatar));
    expect(avatar.showOnlineIndicator, isFalse);
  });

  testWidgets('a channel row shows the current user last in a group', (tester) async {
    final channelState = ChannelState(channel: _general, members: _directMembers);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(channelState: channelState, query: '')));

    final avatar = tester.widget<StreamUserAvatarGroup>(find.byType(StreamUserAvatarGroup));
    expect(avatar.users.map((it) => it.id), ['mateo', 'me']);
  });

  testWidgets('a channel row shows the image of the channel', (tester) async {
    const image = 'https://example.com/channel.png';
    final channel = ChannelModel(type: 'messaging', id: 'general', extraData: const {'image': image}, memberCount: 3);
    final channelState = ChannelState(channel: channel, members: _directMembers);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(channelState: channelState, query: '')));

    expect(tester.widget<StreamAvatar>(find.byType(StreamAvatar)).props.imageUrl, image);
  });

  testWidgets('a channel row announces a group', (tester) async {
    final channel = ChannelModel(type: 'messaging', id: 'general', memberCount: 3);
    final channelState = ChannelState(channel: channel, members: _directMembers);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(channelState: channelState, query: '')));

    expect(find.bySemanticsLabel(RegExp('Group')), findsOneWidget);
  });

  testWidgets('a channel row does not announce a direct conversation as a group', (tester) async {
    final channelState = ChannelState(channel: _direct, members: _directMembers);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(channelState: channelState, query: '')));

    expect(find.bySemanticsLabel(RegExp('Group')), findsNothing);
  });

  testWidgets('a channel row does not announce a direct conversation without a member count as a group', (
    tester,
  ) async {
    final channel = ChannelModel(type: 'messaging', id: '!members-1');
    final channelState = ChannelState(channel: channel, members: _directMembers);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(channelState: channelState, query: '')));

    expect(find.bySemanticsLabel(RegExp('Group')), findsNothing);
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
          query: '',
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
          query: '',
        ),
      ),
    );

    expect(find.text('You · General', findRichText: true), findsOneWidget);
  });

  testWidgets('a message row leaves out the name of a direct conversation', (tester) async {
    final message = Message(
      text: 'The deck',
      user: User(id: 'me', name: 'Me'),
    );
    final channel = _direct.copyWith(members: _directMembers);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchMessageItem(message: message, channel: channel, query: '')));

    expect(find.text('You', findRichText: true), findsOneWidget);
  });

  testWidgets('a message row leaves out a channel without members or a name', (tester) async {
    final message = Message(
      text: 'The deck',
      user: User(id: 'mateo', name: 'Mateo'),
    );
    final channel = ChannelModel(type: 'messaging', id: 'general', memberCount: 3, members: const []);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchMessageItem(message: message, channel: channel, query: '')));

    expect(find.text('Mateo', findRichText: true), findsOneWidget);
  });

  testWidgets('a system message row in a channel without members or a name has no title', (tester) async {
    final message = Message(text: 'Mateo joined', type: MessageType.system);
    final channel = ChannelModel(type: 'messaging', id: 'general', memberCount: 3);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchMessageItem(message: message, channel: channel, query: '')));

    expect(find.text('No title', findRichText: true), findsOneWidget);
  });

  for (final online in [true, false]) {
    testWidgets('a message row shows that the sender is ${online ? 'online' : 'offline'}', (tester) async {
      final message = Message(
        text: 'Hello',
        user: User(id: 'mateo', name: 'Mateo', online: online),
      );

      await tester.pumpWidget(
        _wrap(StreamUnifiedSearchMessageItem(message: message, channel: _general, query: '')),
      );

      final indicator = tester.widget<StreamOnlineIndicator>(find.byType(StreamOnlineIndicator));
      expect(indicator.props.isOnline, online);
    });
  }

  testWidgets('a system message row shows the channel even when it has a sender', (tester) async {
    final message = Message(
      text: 'Mateo joined',
      type: MessageType.system,
      user: User(id: 'mateo', name: 'Mateo'),
    );
    final channel = ChannelModel(
      type: 'messaging',
      id: 'general',
      extraData: const {'name': 'Design team'},
      memberCount: 3,
      members: _directMembers,
    );

    await tester.pumpWidget(_wrap(StreamUnifiedSearchMessageItem(message: message, channel: channel, query: '')));

    expect(find.byType(StreamUserAvatar), findsNothing);
    expect(find.byType(StreamAvatar), findsOneWidget);
    expect(find.text('Design team', findRichText: true), findsOneWidget);
  });

  testWidgets('a system message row shows the image of the channel', (tester) async {
    const image = 'https://example.com/channel.png';
    final message = Message(text: 'Mateo joined', type: MessageType.system);
    final channel = ChannelModel(type: 'messaging', id: 'general', extraData: const {'image': image}, memberCount: 3);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchMessageItem(message: message, channel: channel, query: '')));

    expect(tester.widget<StreamAvatar>(find.byType(StreamAvatar)).props.imageUrl, image);
  });

  testWidgets('a system message row without a sender shows the channel', (tester) async {
    await tester.pumpWidget(
      _wrap(
        StreamUnifiedSearchMessageItem(
          message: Message(text: 'Mateo joined', type: MessageType.system),
          channel: _general,
          query: '',
        ),
      ),
    );

    expect(find.text('General', findRichText: true), findsOneWidget);
  });

  testWidgets('a system message row shows the sender when the channel is missing', (tester) async {
    final message = Message(
      text: 'Mateo joined',
      type: MessageType.system,
      user: User(id: 'mateo', name: 'Mateo'),
    );

    await tester.pumpWidget(_wrap(StreamUnifiedSearchMessageItem(message: message, query: '')));

    expect(find.byType(StreamUserAvatar), findsOneWidget);
    expect(find.text('Mateo', findRichText: true), findsOneWidget);
  });

  testWidgets('a message row shows the channel when the sender is missing', (tester) async {
    final message = Message(text: 'Hello');

    await tester.pumpWidget(
      _wrap(StreamUnifiedSearchMessageItem(message: message, channel: _general, query: '')),
    );

    expect(find.text('General', findRichText: true), findsOneWidget);
  });

  testWidgets('a user row highlights a match in the name and the ID', (tester) async {
    final user = User(id: 'mateo-ruiz', name: 'Mateo Ruiz');

    await tester.pumpWidget(_wrap(StreamUnifiedSearchUserItem(user: user, query: 'mateo')));

    expect(_highlights(tester, find.byType(StreamUnifiedSearchUserItem)), hasLength(2));
  });

  testWidgets('a match in the ID of a user stands out in the primary text color', (tester) async {
    final user = User(id: 'mateo-1', name: 'M');

    await tester.pumpWidget(_wrap(StreamUnifiedSearchUserItem(user: user, query: 'mateo', onTap: () {})));

    Color? matchColor;
    tester.widget<RichText>(find.text('@mateo-1', findRichText: true)).text.visitChildren((span) {
      if (span case TextSpan(text: 'mateo', :final style)) matchColor = style?.color;
      return true;
    });
    expect(matchColor, tester.element(find.byType(Scaffold)).streamColorScheme.textPrimary);
  });

  testWidgets('a channel row highlights a match in the name', (tester) async {
    final channelState = ChannelState(channel: _general);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(channelState: channelState, query: 'general')));

    expect(_highlights(tester, find.byType(StreamUnifiedSearchChannelItem)), hasLength(1));
  });

  testWidgets('a message row highlights a match in the group name and the text', (tester) async {
    await tester.pumpWidget(
      _wrap(
        StreamUnifiedSearchMessageItem(
          message: Message(
            text: 'A general question',
            user: User(id: 'mateo', name: 'Mateo'),
          ),
          channel: _general,
          query: 'general',
        ),
      ),
    );

    expect(_highlights(tester, find.byType(StreamUnifiedSearchMessageItem)), hasLength(2));
  });

  testWidgets('a highlight sits behind the matched word', (tester) async {
    await tester.pumpWidget(
      _wrap(
        StreamUnifiedSearchMessageItem(
          message: Message(
            text: 'The deck',
            user: User(id: 'mateo', name: 'Mateo'),
          ),
          channel: _general,
          query: 'general',
        ),
      ),
    );

    final word = _wordRect(tester, find.text('Mateo · General', findRichText: true).last, 'General');
    final highlight = _highlights(tester, find.byType(StreamUnifiedSearchMessageItem)).single;
    expect(highlight.left, lessThanOrEqualTo(word.left));
    expect(highlight.right, greaterThanOrEqualTo(word.right));
    expect(highlight.width, lessThan(word.width * 1.5));
  });

  testWidgets('a highlight ends with its word at an underscore', (tester) async {
    final user = User(id: 'ethan_park', name: 'E');

    await tester.pumpWidget(_wrap(StreamUnifiedSearchUserItem(user: user, query: 'ethan')));

    final rest = _wordRect(tester, find.text('@ethan_park', findRichText: true).last, 'park');
    final highlight = _highlights(tester, find.byType(StreamUnifiedSearchUserItem)).single;
    expect(highlight.right, lessThan(rest.left));
  });

  testWidgets('a match cut off by the ellipsis has a single highlight', (tester) async {
    await tester.pumpWidget(
      _wrap(
        StreamUnifiedSearchMessageItem(
          message: Message(text: 'Ask ${'mateo' * 40} today'),
          query: 'mateo',
        ),
      ),
    );

    expect(_highlights(tester, find.byType(StreamUnifiedSearchMessageItem)), hasLength(1));
  });

  final rows = <String, Widget Function(VoidCallback? onTap)>{
    'user': (onTap) => StreamUnifiedSearchUserItem(
      user: User(id: 'mateo', name: 'Mateo'),
      query: 'mateo',
      onTap: onTap,
    ),
    'channel': (onTap) => StreamUnifiedSearchChannelItem(
      channelState: ChannelState(channel: _general),
      query: 'general',
      onTap: onTap,
    ),
    'message': (onTap) => StreamUnifiedSearchMessageItem(
      message: Message(
        text: 'The deck',
        user: User(id: 'mateo', name: 'Mateo'),
      ),
      channel: _general,
      query: 'mateo deck',
      onTap: onTap,
    ),
  };

  for (final MapEntry(key: name, value: row) in rows.entries) {
    testWidgets('a $name row shows its text as disabled without a callback', (tester) async {
      await tester.pumpWidget(_wrap(row(() {})));
      final disabled = tester.element(find.byType(Scaffold)).streamColorScheme.textDisabled;
      expect(_textColors(tester), isNot(contains(disabled)));

      await tester.pumpWidget(_wrap(row(null)));
      await tester.pumpAndSettle();
      expect(_textColors(tester), {disabled});
    });
  }

  testWidgets('a row highlights nothing without a match', (tester) async {
    final user = User(id: 'mateo-1', name: 'Mateo');

    await tester.pumpWidget(_wrap(StreamUnifiedSearchUserItem(user: user, query: 'elena')));

    expect(_highlights(tester, find.byType(StreamUnifiedSearchUserItem)), isEmpty);
  });
}

// The match highlights the widget of [finder] draws.
List<Rect> _highlights(WidgetTester tester, Finder finder) {
  final color = tester.element(finder).streamColorScheme.backgroundHighlight.toARGB32();

  final highlights = <Rect>[];
  expect(
    finder,
    paints..everything((method, arguments) {
      if (method == #drawRRect && (arguments[1] as Paint).color.toARGB32() == color) {
        highlights.add((arguments[0] as RRect).outerRect);
      }
      return true;
    }),
  );
  return highlights;
}

// Where [word] is drawn in the text found by [finder].
Rect _wordRect(WidgetTester tester, Finder finder, String word) {
  final paragraph = tester.renderObject<RenderParagraph>(finder);
  final start = paragraph.text.toPlainText().indexOf(word);
  final selection = TextSelection(baseOffset: start, extentOffset: start + word.length);
  final box = paragraph.getBoxesForSelection(selection).single.toRect();
  return box.shift(paragraph.localToGlobal(Offset.zero));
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

// The colors of the text in the row, leaving out its avatar.
Set<Color?> _textColors(WidgetTester tester) {
  final colors = <Color?>{};
  final texts = find.descendant(of: find.byType(Column), matching: find.byType(RichText));
  for (final text in tester.widgetList<RichText>(texts)) {
    void visit(InlineSpan span, Color? inherited) {
      final color = span.style?.color ?? inherited;
      if (span is! TextSpan) return;
      if (span.text?.isNotEmpty ?? false) colors.add(color);
      for (final child in span.children ?? const <InlineSpan>[]) {
        visit(child, color);
      }
    }

    visit(text.text, null);
  }
  return colors;
}
