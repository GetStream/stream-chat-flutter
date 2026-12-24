import 'dart:async';

import 'package:flutter_portal/flutter_portal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

void main() {
  testWidgets('draws mentions in the mention list by default', (tester) async {
    await _pumpAutocomplete(
      tester,
      suggestions: _value<StreamMention>(const StreamMentionTrigger(), [const StreamHereMention()]),
    );

    expect(find.byType(StreamMentionSuggestionList), findsOneWidget);
  });

  testWidgets('gives the default rows no tap handler when onSelect is null', (tester) async {
    await _pumpAutocomplete(
      tester,
      suggestions: _value<StreamMention>(const StreamMentionTrigger(), [const StreamHereMention()]),
    );

    final row = find.descendant(of: find.byType(StreamMentionItem), matching: find.byType(InkWell));
    expect(tester.widget<InkWell>(row).onTap, isNull);
  });

  testWidgets('gives the default rows a tap handler when onSelect is given', (tester) async {
    await _pumpAutocomplete(
      tester,
      suggestions: _value<StreamMention>(const StreamMentionTrigger(), [const StreamHereMention()]),
      onSelect: (_) {},
    );

    final row = find.descendant(of: find.byType(StreamMentionItem), matching: find.byType(InkWell));
    expect(tester.widget<InkWell>(row).onTap, isNotNull);
  });

  testWidgets('draws commands in the command list by default', (tester) async {
    await _pumpAutocomplete(
      tester,
      suggestions: _value<StreamCommandOption>(const StreamCommandTrigger(), [
        StreamCommandOption(Command(name: 'giphy')),
      ]),
    );

    expect(find.byType(StreamCommandSuggestionList), findsOneWidget);
  });

  testWidgets('asserts when no case draws the options of a custom trigger', (tester) async {
    await _pumpAutocomplete(tester, suggestions: _value<String>(_TagTrigger(), ['rocket']));

    expect(tester.takeException(), isA<AssertionError>());
  });

  testWidgets('does not assert for a failed search of a custom trigger', (tester) async {
    await _pumpAutocomplete(
      tester,
      suggestions: _value<String>(_TagTrigger(), const [], error: StateError('offline')),
    );

    expect(tester.takeException(), isNull);
  });

  testWidgets('uses the app-wide autocompleteView without an autocompleteBuilder', (tester) async {
    await _pumpAutocomplete(
      tester,
      suggestions: _value<String>(_TagTrigger(), ['rocket']),
      autocompleteView: _label('app'),
    );

    expect(find.text('app'), findsOneWidget);
  });

  testWidgets('uses the autocompleteBuilder over the app-wide autocompleteView', (tester) async {
    await _pumpAutocomplete(
      tester,
      suggestions: _value<String>(_TagTrigger(), ['rocket']),
      autocompleteBuilder: _label('field'),
      autocompleteView: _label('app'),
    );

    expect(find.text('field'), findsOneWidget);
    expect(find.text('app'), findsNothing);
  });
}

StreamAutocompleteValue<T> _value<T extends Object>(
  StreamAutocompleteTrigger<T> trigger,
  List<T> options, {
  Object? error,
}) {
  return StreamAutocompleteValue<T>(
    trigger: trigger,
    query: const StreamAutocompleteQuery(text: '', range: TextRange.collapsed(1)),
    options: options,
    error: error,
  );
}

// Pumps a [StreamAutocomplete] showing [suggestions] next to a field, under an
// app-wide [autocompleteView] when one is given.
Future<void> _pumpAutocomplete(
  WidgetTester tester, {
  required StreamAutocompleteValue<Object> suggestions,
  ValueSetter<Object>? onSelect,
  StreamComponentBuilder<StreamAutocompleteViewProps>? autocompleteBuilder,
  StreamComponentBuilder<StreamAutocompleteViewProps>? autocompleteView,
}) async {
  final listenable = ValueNotifier<StreamAutocompleteValue<Object>?>(suggestions);
  addTearDown(listenable.dispose);

  await tester.pumpWidget(
    MaterialApp(
      home: StreamComponentFactory(
        builders: StreamComponentBuilders(
          extensions: streamChatComponentBuilders(autocompleteView: autocompleteView),
        ),
        child: StreamChatTheme(
          data: StreamChatThemeData(),
          child: Portal(
            child: Scaffold(
              body: Center(
                child: StreamAutocomplete(
                  suggestions: listenable,
                  onSelect: onSelect,
                  autocompleteBuilder: autocompleteBuilder,
                  child: const TextField(),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

// Shows [label] in place of the suggestions.
StreamComponentBuilder<StreamAutocompleteViewProps> _label(String label) {
  return (context, props) => Material(child: Text(label));
}

// A `#` trigger, which these tests never search with.
final class _TagTrigger extends StreamAutocompleteTrigger<String> {
  _TagTrigger() : super(character: '#');

  @override
  FutureOr<List<String>> search(
    StreamAutocompleteQuery query,
    StreamMessageComposerController controller,
  ) => [];

  @override
  void select(String option, StreamMessageComposerController controller) {}
}
