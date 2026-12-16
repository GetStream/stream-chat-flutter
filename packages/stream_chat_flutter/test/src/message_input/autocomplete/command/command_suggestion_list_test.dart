import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../../../material_app_wrapper.dart';

void main() {
  testWidgets('shows the options in a fixed card by default', (tester) async {
    await tester.pumpWidget(_commandSuggestions());

    final card = tester.widget<Card>(find.byType(Card));
    expect(card.elevation, 0);
    expect(card.shape, isNot(isA<RoundedRectangleBorder>()));
  });

  testWidgets('shows the options in a floating card with the floating style', (tester) async {
    await tester.pumpWidget(_commandSuggestions(style: .floating));

    final card = tester.widget<Card>(find.byType(Card));
    expect(card.elevation, 4);
    expect(card.shape, isA<RoundedRectangleBorder>());
  });
}

// The stock command list offering `/giphy` in a card of [style].
Widget _commandSuggestions({AutocompleteOptionsStyle style = .fixed}) {
  final suggestions = StreamAutocompleteValue(
    trigger: const StreamCommandTrigger(),
    query: const StreamAutocompleteQuery(text: '', range: TextRange.collapsed(1)),
    options: [StreamCommandOption(Command(name: 'giphy'))],
  );
  return MaterialAppWrapper(
    home: StreamChatConfiguration(
      data: StreamChatConfigurationData(),
      child: StreamChatTheme(
        data: StreamChatThemeData(),
        child: Scaffold(
          body: StreamCommandSuggestionList(suggestions: suggestions, onSelect: (_) {}, style: style),
        ),
      ),
    ),
  );
}
