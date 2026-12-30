import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_portal/flutter_portal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

void main() {
  testWidgets('draws the options above the field by default', (tester) async {
    await _pumpAutocomplete(tester, suggestions: _suggestions(['rocket']));

    final options = tester.getRect(find.byType(_TagList));
    final field = tester.getRect(find.byType(TextField));
    expect(options.top, lessThan(field.top));
  });

  testWidgets('draws the options below the field with OptionsAlignment.below', (tester) async {
    await _pumpAutocomplete(
      tester,
      suggestions: _suggestions(['rocket']),
      optionsAlignment: OptionsAlignment.below,
    );

    final options = tester.getRect(find.byType(_TagList));
    final field = tester.getRect(find.byType(TextField));
    expect(options.top, greaterThan(field.top));
  });

  testWidgets('keeps showing the suggestions after unfocus when no focusNode is given', (tester) async {
    final focusNode = await _pumpAutocomplete(
      tester,
      suggestions: _suggestions(['rocket']),
      passFocusNode: false,
    );

    focusNode.unfocus();
    await tester.pumpAndSettle();

    expect(find.byType(_TagList), findsOneWidget);
  });

  testWidgets('does not rebuild the child when the suggestions or the focus change', (tester) async {
    final suggestions = _suggestions(const []);
    var builds = 0;
    final focusNode = await _pumpAutocomplete(
      tester,
      suggestions: suggestions,
      onBuildChild: () => builds++,
    );
    final before = builds;

    suggestions.value = _value(['rocket']);
    await tester.pump();
    expect(find.byType(_TagList), findsOneWidget);
    focusNode.unfocus();
    await tester.pumpAndSettle();

    expect(find.byType(_TagList), findsNothing);
    expect(builds, before);
  });

  testWidgets('runs a custom builder on a failed search', (tester) async {
    await _pumpAutocomplete(
      tester,
      suggestions: _suggestions(const [], error: StateError('offline')),
      autocompleteBuilder: _drawError,
    );

    expect(find.text('failed: Bad state: offline'), findsOneWidget);
  });

  testWidgets('calls onSelect with the tapped option', (tester) async {
    final picked = <Object>[];
    await _pumpAutocomplete(
      tester,
      suggestions: _suggestions(['rocket', 'ruby']),
      onSelect: picked.add,
    );

    await tester.tap(find.text('ruby'));
    await tester.pump();

    expect(picked, ['ruby']);
  });

  testWidgets('passes a null onSelect to the autocompleteBuilder when none is given', (tester) async {
    final onSelects = <ValueSetter<Object>?>[];
    await _pumpAutocomplete(
      tester,
      suggestions: _suggestions(['rocket']),
      autocompleteBuilder: (context, props) {
        onSelects.add(props.onSelect);
        return const SizedBox.shrink();
      },
    );

    expect(onSelects, isNotEmpty);
    expect(onSelects, everyElement(isNull));
  });

  testWidgets('calls onTapOutside on a tap outside while options show', (tester) async {
    var taps = 0;
    await _pumpAutocomplete(
      tester,
      suggestions: _suggestions(['rocket']),
      onTapOutside: (_) => taps++,
    );

    await tester.tapAt(const Offset(10, 10));
    await tester.pump();

    expect(taps, 1);
  });

  testWidgets('does not call onTapOutside while no options show', (tester) async {
    var taps = 0;
    await _pumpAutocomplete(
      tester,
      suggestions: _suggestions(const []),
      onTapOutside: (_) => taps++,
    );

    await tester.tapAt(const Offset(10, 10));
    await tester.pump();

    expect(taps, 0);
  });
}

// Suggestions holding [tags], or a failed search's [error], disposed when the
// test ends.
ValueNotifier<StreamAutocompleteValue<Object>?> _suggestions(
  List<String> tags, {
  Object? error,
}) {
  final suggestions = ValueNotifier<StreamAutocompleteValue<Object>?>(_value(tags, error: error));
  addTearDown(suggestions.dispose);
  return suggestions;
}

StreamAutocompleteValue<String> _value(
  List<String> tags, {
  Object? error,
}) {
  return StreamAutocompleteValue<String>(
    trigger: _TagTrigger(),
    query: const StreamAutocompleteQuery(text: 'r', range: TextRange(start: 1, end: 2)),
    options: tags,
    error: error,
  );
}

// Pumps a [StreamAutocomplete] around a focused field in the middle of the
// screen, and returns the field's focus node, which is also passed to the
// autocomplete unless [passFocusNode] is false. [onBuildChild] sees each build
// of the field.
Future<FocusNode> _pumpAutocomplete(
  WidgetTester tester, {
  required ValueListenable<StreamAutocompleteValue<Object>?> suggestions,
  StreamComponentBuilder<StreamAutocompleteViewProps> autocompleteBuilder = _drawTags,
  OptionsAlignment? optionsAlignment,
  ValueSetter<Object>? onSelect,
  TapRegionCallback? onTapOutside,
  VoidCallback? onBuildChild,
  bool passFocusNode = true,
}) async {
  final focusNode = FocusNode();
  addTearDown(focusNode.dispose);
  final field = _Counted(
    onBuild: onBuildChild,
    child: TextField(focusNode: focusNode),
  );

  // Left out when null, so the default alignment applies.
  final autocomplete = switch (optionsAlignment) {
    final alignment? => StreamAutocomplete(
      suggestions: suggestions,
      focusNode: passFocusNode ? focusNode : null,
      onSelect: onSelect,
      onTapOutside: onTapOutside,
      autocompleteBuilder: autocompleteBuilder,
      optionsAlignment: alignment,
      child: field,
    ),
    null => StreamAutocomplete(
      suggestions: suggestions,
      focusNode: passFocusNode ? focusNode : null,
      onSelect: onSelect,
      onTapOutside: onTapOutside,
      autocompleteBuilder: autocompleteBuilder,
      child: field,
    ),
  };

  await tester.pumpWidget(
    MaterialApp(
      home: Portal(
        child: Scaffold(body: Center(child: autocomplete)),
      ),
    ),
  );
  focusNode.requestFocus();
  await tester.pumpAndSettle();
  return focusNode;
}

// Calls [onBuild] on each build.
class _Counted extends StatelessWidget {
  const _Counted({this.onBuild, required this.child});

  final VoidCallback? onBuild;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    onBuild?.call();
    return child;
  }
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

// Lists the tags as plain buttons.
Widget _drawTags(BuildContext context, StreamAutocompleteViewProps props) {
  return switch (props.suggestions) {
    final StreamAutocompleteValue<String> value => _TagList(
      tags: value.options,
      onSelect: props.onSelect,
    ),
    _ => DefaultStreamAutocompleteView(props: props),
  };
}

// Shows the error of a failed search, and nothing otherwise.
Widget _drawError(BuildContext context, StreamAutocompleteViewProps props) {
  return switch (props.suggestions.error) {
    final error? => Material(child: Text('failed: $error')),
    null => const SizedBox.shrink(),
  };
}

class _TagList extends StatelessWidget {
  const _TagList({required this.tags, required this.onSelect});

  final List<String> tags;
  final ValueSetter<String>? onSelect;

  @override
  Widget build(BuildContext context) {
    final onSelect = this.onSelect;
    return Material(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final tag in tags)
            TextButton(
              onPressed: onSelect == null ? null : () => onSelect(tag),
              child: Text(tag),
            ),
        ],
      ),
    );
  }
}
