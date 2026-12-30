// ignore_for_file: cascade_invocations

import 'package:fake_async/fake_async.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'autocomplete_helpers.dart';

void main() {
  group('writing text in place of the query', () {
    test('writes it followed by a space', () {
      final composer = suggestionsComposer(triggers: [TagTrigger()]);
      typeText(composer, 'hi #ro');

      composer.acceptSuggestion('rocket');

      expect(composer.text, 'hi #rocket ');
    });

    test('puts the cursor after the space', () {
      final composer = suggestionsComposer(triggers: [TagTrigger()]);
      typeText(composer, 'hi #ro');

      composer.acceptSuggestion('rocket');

      expect(composer.selection, const TextSelection.collapsed(offset: 11));
    });

    test('adds no space before one that follows', () {
      final composer = suggestionsComposer(triggers: [TagTrigger()]);
      typeText(composer, '#ro there', cursor: 3);

      composer.acceptSuggestion('rocket');

      expect(composer.text, '#rocket there');
    });

    test('puts the cursor after a space that follows', () {
      final composer = suggestionsComposer(triggers: [TagTrigger()]);
      typeText(composer, '#ro there', cursor: 3);

      composer.acceptSuggestion('rocket');

      expect(composer.selection, const TextSelection.collapsed(offset: 8));
    });

    test('without keeping the trigger replaces it too', () {
      final composer = suggestionsComposer(triggers: [TagTrigger()]);
      typeText(composer, 'nice #ro');

      composer.acceptSuggestion('rocket', keepTrigger: false);

      expect(composer.text, 'nice rocket ');
    });

    test('writes in place of a query moved by typing before it', () {
      final composer = suggestionsComposer(triggers: [TagTrigger()]);
      typeText(composer, 'hi #ro');
      typeText(composer, 'oh hi #ro');

      composer.acceptSuggestion('rocket');

      expect(composer.text, 'oh hi #rocket ');
    });

    test('closes the suggestions', () {
      final composer = suggestionsComposer(triggers: [TagTrigger()]);
      typeText(composer, '#ro');

      composer.acceptSuggestion('rocket');

      expect(composer.suggestions.value, isNull);
    });

    test('closes the suggestions even when what is written still matches', () {
      final spaceTrigger = TagTrigger(character: ' ');
      final composer = suggestionsComposer(triggers: [spaceTrigger]);
      typeText(composer, 'hi there');

      composer.acceptSuggestion('friend');

      expect(composer.suggestions.value, isNull);
    });

    test('searches nothing for what it writes, even when that still matches', () {
      fakeAsync((async) {
        final tags = TagTrigger(character: ' ');
        final composer = suggestionsComposer(triggers: [tags]);
        typeText(composer, 'hi there');
        async.elapse(pastDebounce);
        final searched = [...tags.searched];

        composer.acceptSuggestion('friend');
        async.elapse(pastDebounce);

        expect(tags.searched, searched);
      });
    });

    test('stays closed when a listener dismisses as it closes', () {
      fakeAsync((async) {
        final tags = TagTrigger(character: ' ');
        final composer = suggestionsComposer(triggers: [tags]);
        typeText(composer, 'hi there');
        async.elapse(pastDebounce);
        final searched = [...tags.searched];
        composer.suggestions.addListener(() {
          if (composer.suggestions.value == null) composer.dismissSuggestions();
        });

        composer.acceptSuggestion('friend');
        async.elapse(pastDebounce);

        expect(composer.text, 'hi friend ');
        expect(composer.suggestions.value, isNull);
        expect(tags.searched, searched);
      });
    });

    test('keeps what a listener types as it closes', () {
      fakeAsync((async) {
        final tags = TagTrigger();
        final composer = suggestionsComposer(triggers: [tags]);
        typeText(composer, 'hi #ro');
        var typed = false;
        composer.suggestions.addListener(() {
          if (typed || composer.suggestions.value != null) return;
          typed = true;
          typeText(composer, '${composer.text}#ru');
        });

        composer.acceptSuggestion('rocket');
        async.elapse(pastDebounce);

        expect(composer.text, 'hi #rocket #ru');
        expect(composer.suggestions.value?.query.text, 'ru');
      });
    });

    test('keeps a query a text listener opens while it is written', () {
      fakeAsync((async) {
        final composer = suggestionsComposer(triggers: [TagTrigger()]);
        typeText(composer, 'hi #ro');
        var typed = false;
        composer.addListener(() {
          if (typed || composer.text != 'hi #rocket ') return;
          typed = true;
          typeText(composer, '${composer.text}#ru');
        });

        composer.acceptSuggestion('rocket');

        expect(composer.text, 'hi #rocket #ru');
        expect(composer.suggestions.value?.query.text, 'ru');
      });
    });

    test('with empty text does nothing', () {
      final composer = suggestionsComposer(triggers: [TagTrigger()]);
      typeText(composer, '#ro');

      composer.acceptSuggestion('');

      expect(composer.text, '#ro');
    });

    test('does nothing while no suggestions are open', () {
      final composer = suggestionsComposer(triggers: [TagTrigger()], text: 'hi');

      composer.acceptSuggestion('rocket');

      expect(composer.text, 'hi');
    });
  });

  group('picking an option', () {
    test('applies it through its trigger', () {
      fakeAsync((async) {
        final composer = suggestionsComposer(triggers: [TagTrigger()]);
        typeText(composer, 'go #ro');
        async.flushMicrotasks();

        composer.selectSuggestion('rocket');

        expect(composer.text, 'go #rocket ');
      });
    });

    test('leaves the suggestions open when the trigger changes nothing', () {
      fakeAsync((async) {
        final composer = suggestionsComposer(triggers: [TagTrigger(writes: false)]);
        typeText(composer, '#ro');
        async.flushMicrotasks();

        composer.selectSuggestion('rocket');

        expect(composer.suggestions.value?.options, ['rocket']);
      });
    });

    test('keeps open a query the trigger starts', () {
      fakeAsync((async) {
        final composer = suggestionsComposer(triggers: [_ChainTrigger()]);
        typeText(composer, '#ro');
        async.flushMicrotasks();

        composer.selectSuggestion('rocket');
        async.elapse(pastDebounce);

        expect(composer.text, '#rocket #ru');
        expect(composer.suggestions.value?.options, ['ruby']);
      });
    });

    test('ignores an option that is not offered', () {
      fakeAsync((async) {
        final composer = suggestionsComposer(triggers: [TagTrigger()]);
        typeText(composer, '#ro');
        async.flushMicrotasks();

        composer.selectSuggestion('flutter');

        expect(composer.text, '#ro');
        expect(composer.suggestions.value, isNotNull);
      });
    });

    test('does nothing while no suggestions are open', () {
      final composer = suggestionsComposer(triggers: [TagTrigger()], text: 'hi');

      composer.selectSuggestion('rocket');

      expect(composer.text, 'hi');
    });
  });
}

// Suggests the tags starting with what is typed after `#`. Picking one writes
// it, then starts typing `#ru` after it.
final class _ChainTrigger extends StreamAutocompleteTrigger<String> {
  _ChainTrigger() : super(character: '#');

  @override
  List<String> search(StreamAutocompleteQuery query, StreamMessageComposerController controller) {
    return [
      for (final tag in const ['rocket', 'ruby'])
        if (tag.startsWith(query.text)) tag,
    ];
  }

  @override
  void select(String option, StreamMessageComposerController controller) {
    controller.acceptSuggestion(option);
    final text = '${controller.text}#ru';
    controller.textEditingValue = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
