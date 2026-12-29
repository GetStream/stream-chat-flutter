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
          query: '',
          user: User(id: 'mateo-1', name: 'Mateo'),
        ),
      ),
    );

    expect(find.text('@mateo-1'), findsOneWidget);
  });

  testWidgets('a user row shows that the user is online', (tester) async {
    final user = User(id: 'mateo', name: 'Mateo', online: true);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchUserItem(query: '', user: user)));

    final indicator = tester.widget<StreamOnlineIndicator>(find.byType(StreamOnlineIndicator));
    expect(indicator.props.isOnline, isTrue);
  });

  testWidgets('a channel row shows how many members a group has', (tester) async {
    final channel = ChannelState(
      channel: ChannelModel(type: 'messaging', id: 'general', extraData: const {'name': 'General'}, memberCount: 3),
    );

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(query: '', channel: channel)));

    expect(find.text('3 Members'), findsOneWidget);
  });

  testWidgets('a channel row names a direct conversation after the other member', (tester) async {
    final channel = ChannelState(channel: _directChannel(), members: _directChannelMembers());

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(query: '', channel: channel)));

    expect(find.text('Mateo'), findsOneWidget);
  });

  testWidgets('a channel row says that a one-to-one conversation is a direct message', (tester) async {
    final channel = ChannelState(channel: _directChannel(), members: _directChannelMembers());

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(query: '', channel: channel)));

    expect(find.text('Direct message'), findsOneWidget);
  });

  testWidgets('a channel row names a group without a name after its loaded members only', (tester) async {
    final members = [
      ..._directChannelMembers(),
      Member(
        user: User(id: 'elena', name: 'Elena'),
      ),
      Member(
        user: User(id: 'ana', name: 'Ana'),
      ),
    ];
    final model = ChannelModel(type: 'messaging', id: '!members-2', memberCount: 9);
    final channel = ChannelState(channel: model, members: members);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(query: '', channel: channel)));

    expect(find.text('Ana, Elena, Mateo'), findsOneWidget);
  });

  testWidgets('a channel row without members or a name has no title', (tester) async {
    final channel = ChannelState(channel: _directChannel());

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(query: '', channel: channel)));

    expect(find.text('No title'), findsOneWidget);
  });

  testWidgets('a channel row shows that the other member is online', (tester) async {
    final members = [
      Member(
        user: User(id: 'me', name: 'Me'),
      ),
      Member(
        user: User(id: 'mateo', name: 'Mateo', online: true),
      ),
    ];
    final channel = ChannelState(channel: _directChannel(), members: members);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(query: '', channel: channel)));

    final avatar = tester.widget<StreamUserAvatar>(find.byType(StreamUserAvatar));
    expect(avatar.user.id, 'mateo');
    expect(avatar.showOnlineIndicator, isTrue);
  });

  testWidgets('a channel row shows no online indicator for an offline member', (tester) async {
    final channel = ChannelState(channel: _directChannel(), members: _directChannelMembers());

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(query: '', channel: channel)));

    final avatar = tester.widget<StreamUserAvatar>(find.byType(StreamUserAvatar));
    expect(avatar.showOnlineIndicator, isFalse);
  });

  testWidgets('a channel row shows the current user last in a group', (tester) async {
    final channel = ChannelState(channel: _generalChannel(), members: _directChannelMembers());

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(query: '', channel: channel)));

    final avatar = tester.widget<StreamUserAvatarGroup>(find.byType(StreamUserAvatarGroup));
    expect(avatar.users.map((it) => it.id), ['mateo', 'me']);
  });

  testWidgets('a channel row shows the image of the channel', (tester) async {
    const image = 'https://example.com/channel.png';
    final model = ChannelModel(type: 'messaging', id: 'general', extraData: const {'image': image}, memberCount: 3);
    final channel = ChannelState(channel: model, members: _directChannelMembers());

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(query: '', channel: channel)));

    expect(tester.widget<StreamAvatar>(find.byType(StreamAvatar)).props.imageUrl, image);
  });

  testWidgets('a channel row announces a group', (tester) async {
    final model = ChannelModel(type: 'messaging', id: 'general', memberCount: 3);
    final channel = ChannelState(channel: model, members: _directChannelMembers());

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(query: '', channel: channel)));

    expect(find.bySemanticsLabel(RegExp('Group')), findsOneWidget);
  });

  testWidgets('a channel row does not announce a direct conversation as a group', (tester) async {
    final channel = ChannelState(channel: _directChannel(), members: _directChannelMembers());

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(query: '', channel: channel)));

    expect(find.bySemanticsLabel(RegExp('Group')), findsNothing);
  });

  testWidgets('a channel row does not announce a direct conversation without a member count as a group', (
    tester,
  ) async {
    final model = ChannelModel(type: 'messaging', id: '!members-1');
    final channel = ChannelState(channel: model, members: _directChannelMembers());

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(query: '', channel: channel)));

    expect(find.bySemanticsLabel(RegExp('Group')), findsNothing);
  });

  testWidgets('a message row names the sender and the group', (tester) async {
    await tester.pumpWidget(
      _wrap(
        StreamUnifiedSearchMessageItem(
          query: '',
          message: Message(
            text: 'The deck',
            user: User(id: 'mateo', name: 'Mateo'),
          ),
          channel: _generalChannel(),
        ),
      ),
    );

    expect(find.text('Mateo · General', findRichText: true), findsOneWidget);
  });

  testWidgets('a message row names the current user "You"', (tester) async {
    await tester.pumpWidget(
      _wrap(
        StreamUnifiedSearchMessageItem(
          query: '',
          message: Message(
            text: 'The deck',
            user: User(id: 'me', name: 'Me'),
          ),
          channel: _generalChannel(),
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
    final channel = _directChannel().copyWith(members: _directChannelMembers());

    await tester.pumpWidget(_wrap(StreamUnifiedSearchMessageItem(query: '', message: message, channel: channel)));

    expect(find.text('You', findRichText: true), findsOneWidget);
  });

  testWidgets('a message row leaves out a channel without members or a name', (tester) async {
    final message = Message(
      text: 'The deck',
      user: User(id: 'mateo', name: 'Mateo'),
    );
    final channel = ChannelModel(type: 'messaging', id: 'general', memberCount: 3);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchMessageItem(query: '', message: message, channel: channel)));

    expect(find.text('Mateo', findRichText: true), findsOneWidget);
  });

  for (final online in [true, false]) {
    testWidgets('a message row shows that the sender is ${online ? 'online' : 'offline'}', (tester) async {
      final message = Message(
        text: 'Hello',
        user: User(id: 'mateo', name: 'Mateo', online: online),
      );

      await tester.pumpWidget(
        _wrap(StreamUnifiedSearchMessageItem(query: '', message: message, channel: _generalChannel())),
      );

      final indicator = tester.widget<StreamOnlineIndicator>(find.byType(StreamOnlineIndicator));
      expect(indicator.props.isOnline, online);
    });
  }

  testWidgets('a system message row names only its channel', (tester) async {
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
      members: _directChannelMembers(),
    );

    await tester.pumpWidget(_wrap(StreamUnifiedSearchMessageItem(query: '', message: message, channel: channel)));

    expect(find.byType(StreamUserAvatar), findsNothing);
    expect(find.byType(StreamAvatar), findsOneWidget);
    expect(find.text('Design team', findRichText: true), findsOneWidget);
  });

  testWidgets('a system message row names the sender when its channel has no name or members', (tester) async {
    final message = Message(
      text: 'Mateo joined',
      type: MessageType.system,
      user: User(id: 'mateo', name: 'Mateo'),
    );
    final channel = ChannelModel(type: 'messaging', id: 'general', memberCount: 3);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchMessageItem(query: '', message: message, channel: channel)));

    expect(find.text('Mateo', findRichText: true), findsOneWidget);
  });

  testWidgets('a system message row shows the image of the channel', (tester) async {
    const image = 'https://example.com/channel.png';
    final message = Message(text: 'Mateo joined', type: MessageType.system);
    final channel = ChannelModel(type: 'messaging', id: 'general', extraData: const {'image': image}, memberCount: 3);

    await tester.pumpWidget(_wrap(StreamUnifiedSearchMessageItem(query: '', message: message, channel: channel)));

    expect(tester.widget<StreamAvatar>(find.byType(StreamAvatar)).props.imageUrl, image);
  });

  testWidgets('a message row without a sender names the channel', (tester) async {
    final message = Message(text: 'Welcome');

    await tester.pumpWidget(
      _wrap(StreamUnifiedSearchMessageItem(query: '', message: message, channel: _generalChannel())),
    );

    expect(find.text('General', findRichText: true), findsOneWidget);
  });

  testWidgets('a message row without a sender or a channel name has no title', (tester) async {
    final message = Message(id: 'm1', text: 'Hello');

    await tester.pumpWidget(_wrap(StreamUnifiedSearchMessageItem(query: '', message: message)));

    expect(find.text('No title'), findsOneWidget);
  });

  testWidgets('a message row shows a text with line breaks on one line', (tester) async {
    final message = Message(
      text: 'Hi all\n\nThe deck is ready',
      user: User(id: 'mateo', name: 'Mateo'),
    );

    await tester.pumpWidget(
      _wrap(StreamUnifiedSearchMessageItem(query: '', message: message, channel: _generalChannel())),
    );

    expect(find.text('Hi all The deck is ready', findRichText: true), findsOneWidget);
  });

  group('a message row with a long text', () {
    const longText = 'We moved the weekly sync to Friday, so please ask Mateo for the new link to the notes';

    // The text the row shows for a search of [query].
    Future<String> shownText(
      WidgetTester tester, {
      String text = longText,
      String query = 'mateo',
      double width = 390,
      double textScale = 1,
      double? letterSpacing,
    }) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 800);
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _wrap(
          MediaQuery(
            data: MediaQueryData(
              size: tester.view.physicalSize,
              textScaler: .linear(textScale),
              letterSpacingOverride: letterSpacing,
            ),
            child: StreamUnifiedSearchMessageItem(
              query: query,
              message: Message(text: text),
            ),
          ),
        ),
      );

      final row = find.byType(StreamUnifiedSearchMessageItem);
      final texts = find.descendant(of: row, matching: find.byType(RichText));
      return tester.renderObject<RenderParagraph>(texts.last).text.toPlainText();
    }

    testWidgets('shows its match in a narrow row', (tester) async {
      final shown = await shownText(tester, width: 320);

      expect(shown, startsWith('… '));
      expect(longText, endsWith(shown.substring(2)));
      expect(_highlights(tester, find.byType(StreamUnifiedSearchMessageItem)), hasLength(1));
    });

    testWidgets('shows its match with large text', (tester) async {
      final shown = await shownText(tester, textScale: 2);

      expect(shown, startsWith('… '));
      expect(longText, endsWith(shown.substring(2)));
      expect(_highlights(tester, find.byType(StreamUnifiedSearchMessageItem)), hasLength(1));
    });

    testWidgets('is not cut at the start when its match fits', (tester) async {
      expect(await shownText(tester, width: 1600), longText);
    });

    testWidgets('is not cut at the start when all of it fits', (tester) async {
      const short = 'Please ask the team lead Mateo';

      expect(await shownText(tester, text: short, width: 530), short);
    });

    testWidgets('is not cut at the start when it begins with its match', (tester) async {
      const first = 'Accessibility report';

      expect(await shownText(tester, text: first, query: 'accessibility', textScale: 2), first);
    });

    testWidgets('is not cut inside a word', (tester) async {
      const contraction = "We were told I really don't want to ask Mateo about the new link";

      expect(await shownText(tester, text: contraction, width: 600), startsWith('… want'));
    });

    testWidgets('is not cut at the start without a match', (tester) async {
      expect(await shownText(tester, query: 'elena'), longText);
    });

    testWidgets('is cut at the start when letter spacing makes its match too wide', (tester) async {
      const short = 'Please ask the team lead Mateo';

      expect(await shownText(tester, text: short, width: 540), short);
      expect(await shownText(tester, text: short, width: 540, letterSpacing: 4), startsWith('… '));
    });

    testWidgets('leaves out the words before a long match that would cut it off', (tester) async {
      const long = 'Please send the whole accessibility report';

      expect(await shownText(tester, text: long, query: 'accessibility'), '… accessibility report');
    });

    testWidgets('is read in full by screen readers', (tester) async {
      expect(await shownText(tester), startsWith('… '));
      expect(find.bySemanticsLabel(RegExp(RegExp.escape(longText))), findsOneWidget);
    });

    testWidgets('keeps more words before a match at its end', (tester) async {
      const end = 'We moved the weekly sync to Friday, so ask Mateo';

      final beforeEnd = (await shownText(tester, text: end, width: 480)).split('Mateo').first;
      final beforeRest = (await shownText(
        tester,
        text: '$end for the new link to the notes',
        width: 480,
      )).split('Mateo').first;

      expect(beforeEnd.length, greaterThan(beforeRest.length));
    });
  });

  group('a message row with matched terms', () {
    // The parts of [text] the row highlights.
    Future<List<String>> highlightedParts(
      WidgetTester tester, {
      required String text,
      required String query,
      required List<String> matchedTerms,
    }) async {
      await tester.pumpWidget(
        _wrap(
          StreamUnifiedSearchMessageItem(
            query: query,
            message: Message(text: text),
            matchedTerms: matchedTerms,
          ),
        ),
      );

      final row = find.byType(StreamUnifiedSearchMessageItem);
      final texts = find.descendant(of: row, matching: find.byType(RichText));

      final parts = <String>[];
      tester.widget<RichText>(texts.last).text.visitChildren((span) {
        if (span case TextSpan(:final text?, :final style?) when style.fontWeight == .w600) parts.add(text);
        return true;
      });
      return parts;
    }

    testWidgets('highlights a word that differs from the searched one', (tester) async {
      final parts = await highlightedParts(
        tester,
        text: 'Big Party tonight',
        query: 'parties',
        matchedTerms: ['party'],
      );

      expect(parts, ['Party']);
    });

    testWidgets('highlights only the searched start of a word', (tester) async {
      final parts = await highlightedParts(
        tester,
        text: 'A well-tested test',
        query: 'test',
        matchedTerms: ['tested', 'test'],
      );

      expect(parts, ['test', 'test']);
    });

    testWidgets('does not highlight a word that only contains a term', (tester) async {
      final parts = await highlightedParts(
        tester,
        text: 'A test testimonial retest',
        query: 'Testing',
        matchedTerms: ['test'],
      );

      expect(parts, ['test']);
    });

    testWidgets('highlights a word next to an underscore', (tester) async {
      final parts = await highlightedParts(
        tester,
        text: 'Run my_test_case now',
        query: 'Testing',
        matchedTerms: ['test'],
      );

      expect(parts, ['test']);
    });

    testWidgets('highlights a whole contraction', (tester) async {
      final parts = await highlightedParts(
        tester,
        text: "I can't, but you can",
        query: "can't",
        matchedTerms: ['can', "can't"],
      );

      expect(parts, ["can't", 'can']);
    });

    testWidgets('highlights a word with an accent', (tester) async {
      final parts = await highlightedParts(
        tester,
        text: 'Meet at the CAFÉ',
        query: 'cafes',
        matchedTerms: ['café'],
      );

      expect(parts, ['CAFÉ']);
    });

    testWidgets('highlights an emoji next to a word', (tester) async {
      final parts = await highlightedParts(
        tester,
        text: 'Nice🔥work',
        query: '🔥',
        matchedTerms: ['🔥'],
      );

      expect(parts, ['🔥']);
    });

    testWidgets('highlights words written without spaces', (tester) async {
      final parts = await highlightedParts(
        tester,
        text: '私は東京タワーに行く',
        query: '東京タワー',
        matchedTerms: ['東京', 'タワー'],
      );

      expect(parts, ['東京', 'タワー']);
    });

    testWidgets('does not highlight a part of a contraction', (tester) async {
      final parts = await highlightedParts(
        tester,
        text: "I can't, but you can",
        query: 'can',
        matchedTerms: ['can'],
      );

      expect(parts, ['can']);
    });

    testWidgets('highlights a contraction with a curly apostrophe', (tester) async {
      final parts = await highlightedParts(
        tester,
        text: 'I can’t go',
        query: "can't",
        matchedTerms: ["can't"],
      );

      expect(parts, ['can’t']);
    });

    testWidgets('highlights a word next to one written without spaces', (tester) async {
      final parts = await highlightedParts(
        tester,
        text: 'iPhone東京',
        query: 'iphones',
        matchedTerms: ['iphone'],
      );

      expect(parts, ['iPhone']);
    });

    testWidgets('highlights an emoji with a variation selector next to a word', (tester) async {
      final parts = await highlightedParts(
        tester,
        text: 'love\u2764\uFE0Fyou',
        query: '\u2764\uFE0F',
        matchedTerms: ['\u2764\uFE0F'],
      );

      expect(parts, ['\u2764\uFE0F']);
    });

    testWidgets('does not highlight a part of an emoji', (tester) async {
      final parts = await highlightedParts(
        tester,
        text: 'Yes 👍🏽 and 👍',
        query: '👍',
        matchedTerms: ['👍'],
      );

      expect(parts, ['👍']);
    });

    testWidgets('highlights the searched start of a word without its punctuation', (tester) async {
      final parts = await highlightedParts(
        tester,
        text: 'The tested build',
        query: '"test"',
        matchedTerms: ['tested'],
      );

      expect(parts, ['test']);
    });

    testWidgets('does not highlight a searched word that is not a term', (tester) async {
      final parts = await highlightedParts(
        tester,
        text: 'The party team',
        query: 'parties the',
        matchedTerms: ['party'],
      );

      expect(parts, ['party']);
    });

    testWidgets('is cut so that a word that differs from the searched one shows', (tester) async {
      const text = 'We moved the weekly sync to Friday, so please come to the party in the new office at noon';
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 800);
      addTearDown(tester.view.reset);

      final parts = await highlightedParts(
        tester,
        text: text,
        query: 'parties',
        matchedTerms: ['party'],
      );

      expect(parts, ['party']);
      expect(find.textContaining(RegExp('^… .*party'), findRichText: true), findsOneWidget);
    });
  });

  testWidgets('a user row highlights a match in the name and the ID', (tester) async {
    final user = User(id: 'mateo-ruiz', name: 'Mateo Ruiz');

    await tester.pumpWidget(_wrap(StreamUnifiedSearchUserItem(query: 'mateo', user: user)));

    expect(_highlights(tester, find.byType(StreamUnifiedSearchUserItem)), hasLength(2));
  });

  testWidgets('a match in the ID of a user stands out in the primary text color', (tester) async {
    final user = User(id: 'mateo-1', name: 'M');

    await tester.pumpWidget(_wrap(StreamUnifiedSearchUserItem(query: 'mateo', user: user, onTap: () {})));

    Color? matchColor;
    tester.widget<RichText>(find.text('@mateo-1', findRichText: true)).text.visitChildren((span) {
      if (span case TextSpan(text: 'mateo', :final style)) matchColor = style?.color;
      return true;
    });
    expect(matchColor, tester.element(find.byType(Scaffold)).streamColorScheme.textPrimary);
  });

  testWidgets('a channel row highlights a match in the name', (tester) async {
    final channel = ChannelState(channel: _generalChannel());

    await tester.pumpWidget(_wrap(StreamUnifiedSearchChannelItem(query: 'general', channel: channel)));

    expect(_highlights(tester, find.byType(StreamUnifiedSearchChannelItem)), hasLength(1));
  });

  testWidgets('a message row highlights a match in the group name and the text', (tester) async {
    await tester.pumpWidget(
      _wrap(
        StreamUnifiedSearchMessageItem(
          query: 'general',
          message: Message(
            text: 'A general question',
            user: User(id: 'mateo', name: 'Mateo'),
          ),
          channel: _generalChannel(),
        ),
      ),
    );

    expect(_highlights(tester, find.byType(StreamUnifiedSearchMessageItem)), hasLength(2));
  });

  testWidgets('a message row highlights a match of the query in the names when it has matched terms', (tester) async {
    await tester.pumpWidget(
      _wrap(
        StreamUnifiedSearchMessageItem(
          query: 'general',
          message: Message(
            text: 'The deck',
            user: User(id: 'mateo', name: 'Mateo'),
          ),
          channel: _generalChannel(),
          matchedTerms: const ['generals'],
        ),
      ),
    );

    expect(_highlights(tester, find.byType(StreamUnifiedSearchMessageItem)), hasLength(1));
  });

  testWidgets('a highlight covers a word right after an emoji', (tester) async {
    final user = User(id: '1', name: '\u2764\uFE0FMateo');

    await tester.pumpWidget(_wrap(StreamUnifiedSearchUserItem(query: 'mateo', user: user)));

    expect(_highlights(tester, find.byType(StreamUnifiedSearchUserItem)), hasLength(1));
  });

  testWidgets('a highlight sits behind the matched word', (tester) async {
    await tester.pumpWidget(
      _wrap(
        StreamUnifiedSearchMessageItem(
          query: 'general',
          message: Message(
            text: 'The deck',
            user: User(id: 'mateo', name: 'Mateo'),
          ),
          channel: _generalChannel(),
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

    await tester.pumpWidget(_wrap(StreamUnifiedSearchUserItem(query: 'ethan', user: user)));

    final rest = _wordRect(tester, find.text('@ethan_park', findRichText: true).last, 'park');
    final highlight = _highlights(tester, find.byType(StreamUnifiedSearchUserItem)).single;
    expect(highlight.right, lessThan(rest.left));
  });

  testWidgets('a highlight covers only the searched start of a word', (tester) async {
    final user = User(id: '1', name: 'Mateo');

    await tester.pumpWidget(_wrap(StreamUnifiedSearchUserItem(query: 'mat', user: user)));

    final rest = _wordRect(tester, find.text('Mateo', findRichText: true).last, 'eo');
    final highlight = _highlights(tester, find.byType(StreamUnifiedSearchUserItem)).single;
    expect(highlight.right, greaterThanOrEqualTo(rest.left));
    expect(highlight.right, lessThan(rest.center.dx));
  });

  testWidgets('a highlight covers the longest searched start of a word', (tester) async {
    final user = User(id: '1', name: 'Mateo');

    await tester.pumpWidget(_wrap(StreamUnifiedSearchUserItem(query: 'ma mateo', user: user)));

    final word = _wordRect(tester, find.text('Mateo', findRichText: true).last, 'Mateo');
    final highlight = _highlights(tester, find.byType(StreamUnifiedSearchUserItem)).single;
    expect(highlight.right, greaterThanOrEqualTo(word.right));
  });

  testWidgets('a highlight covers a letter that is searched as two', (tester) async {
    final user = User(id: '1', name: 'Æsir');

    await tester.pumpWidget(_wrap(StreamUnifiedSearchUserItem(query: 'aes', user: user)));

    final rest = _wordRect(tester, find.text('Æsir', findRichText: true).last, 'ir');
    final highlight = _highlights(tester, find.byType(StreamUnifiedSearchUserItem)).single;
    expect(highlight.right, greaterThanOrEqualTo(rest.left));
    expect(highlight.right, lessThan(rest.center.dx));
  });

  testWidgets('a match cut off by the ellipsis has a single highlight', (tester) async {
    await tester.pumpWidget(
      _wrap(
        StreamUnifiedSearchMessageItem(
          query: 'mateo' * 40,
          message: Message(text: 'Ask ${'mateo' * 40} today'),
        ),
      ),
    );

    expect(_highlights(tester, find.byType(StreamUnifiedSearchMessageItem)), hasLength(1));
  });

  final rows = <String, Widget Function(VoidCallback? onTap)>{
    'user': (onTap) => StreamUnifiedSearchUserItem(
      query: 'mateo',
      user: User(id: 'mateo', name: 'Mateo'),
      onTap: onTap,
    ),
    'channel': (onTap) => StreamUnifiedSearchChannelItem(
      query: 'general',
      channel: ChannelState(channel: _generalChannel()),
      onTap: onTap,
    ),
    'message': (onTap) => StreamUnifiedSearchMessageItem(
      query: 'mateo deck',
      message: Message(
        text: 'The deck',
        user: User(id: 'mateo', name: 'Mateo'),
      ),
      channel: _generalChannel(),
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

    await tester.pumpWidget(_wrap(StreamUnifiedSearchUserItem(query: 'elena', user: user)));

    expect(_highlights(tester, find.byType(StreamUnifiedSearchUserItem)), isEmpty);
  });

  testWidgets('a row highlights nothing when a word only contains the search', (tester) async {
    final user = User(id: '1', name: 'Unedited');

    await tester.pumpWidget(_wrap(StreamUnifiedSearchUserItem(query: 'edit', user: user)));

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

ChannelModel _generalChannel() => ChannelModel(
  type: 'messaging',
  id: 'general',
  extraData: const {'name': 'General'},
  memberCount: 3,
);

ChannelModel _directChannel() => ChannelModel(type: 'messaging', id: '!members-1', memberCount: 2);

List<Member> _directChannelMembers() => [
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
