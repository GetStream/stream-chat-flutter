import 'package:alchemist/alchemist.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../../../material_app_wrapper.dart';

void main() {
  goldenTest(
    'broadcasts-only autocomplete',
    fileName: 'stream_mention_suggestion_list_broadcasts',
    constraints: const BoxConstraints.tightFor(width: 360, height: 160),
    builder: () => _mentionSuggestions(const [StreamChannelMention(), StreamHereMention()]),
  );

  goldenTest(
    'mixed autocomplete with broadcast, role, group, and user',
    fileName: 'stream_mention_suggestion_list_mixed',
    constraints: const BoxConstraints.tightFor(width: 360, height: 260),
    builder: () => _mentionSuggestions([
      const StreamHereMention(),
      const StreamRoleMention(role: 'host'),
      StreamGroupMention(
        userGroup: UserGroup(id: 'hr-id', name: 'hr', createdAt: DateTime.utc(2024), updatedAt: DateTime.utc(2024)),
      ),
      StreamUserMention(
        user: User(id: 'hannah-id', name: 'Hannah'),
      ),
    ]),
  );

  testWidgets('shows the options in a fixed card by default', (tester) async {
    await tester.pumpWidget(_mentionSuggestions(const [StreamHereMention()]));

    final card = tester.widget<Card>(find.byType(Card));
    expect(card.elevation, 0);
    expect(card.shape, isNot(isA<RoundedRectangleBorder>()));
  });

  testWidgets('shows the options in a floating card with the floating style', (tester) async {
    await tester.pumpWidget(_mentionSuggestions(const [StreamHereMention()], style: .floating));

    final card = tester.widget<Card>(find.byType(Card));
    expect(card.elevation, 4);
    expect(card.shape, isA<RoundedRectangleBorder>());
  });
}

// The stock mention list offering [mentions] in a card of [style].
Widget _mentionSuggestions(
  List<StreamMention> mentions, {
  AutocompleteOptionsStyle style = .fixed,
}) {
  final suggestions = StreamAutocompleteValue(
    trigger: const StreamMentionTrigger(),
    query: const StreamAutocompleteQuery(text: '', range: TextRange.collapsed(1)),
    options: mentions,
  );
  return MaterialAppWrapper(
    home: StreamChatConfiguration(
      data: StreamChatConfigurationData(),
      child: StreamChatTheme(
        data: StreamChatThemeData(),
        child: Scaffold(
          body: StreamMentionSuggestionList(suggestions: suggestions, onSelect: (_) {}, style: style),
        ),
      ),
    ),
  );
}
