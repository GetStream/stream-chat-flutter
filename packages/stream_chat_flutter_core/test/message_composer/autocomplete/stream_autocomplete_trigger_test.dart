import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

void main() {
  const mention = _Trigger('@');

  test('match finds the query typed after the trigger at the start', () {
    expect(_queryIn(mention, '@jo'), 'jo');
  });

  test('match finds the query typed after the trigger after a space', () {
    expect(_queryIn(mention, 'hi @jo'), 'jo');
  });

  test('match finds the query typed right after the trigger', () {
    expect(_queryIn(mention, 'hi @'), '');
  });

  test('match puts the range after the trigger, up to the cursor', () {
    final match = mention.match(_atEnd('hi @jo'));

    expect(match?.range, const TextRange(start: 4, end: 6));
  });

  test('match puts the range after a trigger of more than one character', () {
    const trigger = _Trigger('::');

    final match = trigger.match(_atEnd('hi ::fi'));

    expect(match?.range, const TextRange(start: 5, end: 7));
  });

  test('match uses the last trigger before the cursor', () {
    expect(_queryIn(mention, '@ann and @jo'), 'jo');
  });

  test('match reads only up to the cursor', () {
    const value = TextEditingValue(
      text: '@john',
      selection: TextSelection.collapsed(offset: 3),
    );

    expect(mention.match(value)?.text, 'jo');
  });

  test('match finds nothing without the trigger before the cursor', () {
    expect(_queryIn(mention, 'hello'), isNull);
  });

  test('match finds nothing once a space is typed after the query', () {
    expect(_queryIn(mention, '@jo hi'), isNull);
  });

  test('match finds nothing once a new line is typed after the query', () {
    expect(_queryIn(mention, '@jo\nhello'), isNull);
  });

  test('match finds nothing in text without a cursor', () {
    const value = TextEditingValue(text: '@jo');

    expect(mention.match(value), isNull);
  });

  test('match finds a query typed mid-word by default', () {
    expect(_queryIn(mention, 'hi@jo'), 'jo');
  });

  group('with onlyAfterSpace', () {
    const trigger = _Trigger('@', onlyAfterSpace: true);

    test('match finds the query after a new line', () {
      expect(_queryIn(trigger, 'hi\n@jo'), 'jo');
    });

    test('match finds the query at the start', () {
      expect(_queryIn(trigger, '@jo'), 'jo');
    });

    test('match finds nothing mid-word', () {
      expect(_queryIn(trigger, 'hi@jo'), isNull);
    });
  });

  group('with onlyAtStart', () {
    const trigger = _Trigger('/', onlyAtStart: true);

    test('match finds the query at the start', () {
      expect(_queryIn(trigger, '/gi'), 'gi');
    });

    test('match finds nothing after other text', () {
      expect(_queryIn(trigger, 'hi /gi'), isNull);
    });
  });

  group('with both onlyAtStart and onlyAfterSpace', () {
    const trigger = _Trigger('/', onlyAtStart: true, onlyAfterSpace: true);

    test('match finds the query at the start', () {
      expect(_queryIn(trigger, '/gi'), 'gi');
    });

    test('match finds nothing after whitespace', () {
      expect(_queryIn(trigger, 'hi /gi'), isNull);
    });
  });

  group('with minQueryLength', () {
    const trigger = _Trigger(':', minQueryLength: 2);

    test('match finds nothing until enough characters are typed', () {
      expect(_queryIn(trigger, ':f'), isNull);
    });

    test('match finds the query once enough characters are typed', () {
      expect(_queryIn(trigger, ':fi'), 'fi');
    });
  });
}

// [text] with the cursor at its end.
TextEditingValue _atEnd(String text) {
  return TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: text.length),
  );
}

String? _queryIn(StreamAutocompleteTrigger trigger, String text) {
  return trigger.match(_atEnd(text))?.text;
}

// A trigger whose matching is the default, offering nothing.
final class _Trigger extends StreamAutocompleteTrigger<String> {
  const _Trigger(
    String character, {
    super.onlyAtStart,
    super.onlyAfterSpace,
    super.minQueryLength,
  }) : super(character: character);

  @override
  List<String> search(
    StreamAutocompleteQuery query,
    StreamMessageComposerController controller,
  ) {
    return const [];
  }

  @override
  void select(String option, StreamMessageComposerController controller) {}
}
