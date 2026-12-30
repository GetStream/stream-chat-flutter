import 'package:fake_async/fake_async.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../drafts/drafts_helpers.dart';
import '../fake_chat.dart';

void main() {
  group('when the composer writes the text itself', () {
    test("an edit's text opens no suggestions", () {
      fakeAsync((async) {
        final composer = _composer(FakeChannel());

        composer.edit(sentMessage(text: 'thanks #ro'));
        async.flushMicrotasks();

        expect(composer.suggestions.value, isNull);
      });
    });

    test("a restored draft's text opens no suggestions", () {
      fakeAsync((async) {
        final channel = FakeChannel()..saveDraftElsewhere(savedDraft('thanks #ro'));
        final composer = _composer(channel, draftsEnabled: true);
        async.flushMicrotasks();

        expect(composer.value.text, 'thanks #ro');
        expect(composer.suggestions.value, isNull);
      });
    });

    test('text put back after a send whose channel cannot be created opens no suggestions', () {
      fakeAsync((async) {
        final channel = FakeChannel(created: false)..watchError = StateError('offline');
        final composer = _composer(channel, text: 'thanks #ro');

        composer.sendMessage().ignore();
        async.flushMicrotasks();

        expect(composer.value.text, 'thanks #ro');
        expect(composer.suggestions.value, isNull);
      });
    });

    test('typing afterwards opens suggestions', () {
      fakeAsync((async) {
        final composer = _composer(FakeChannel())..edit(sentMessage(text: 'thanks #ro'));
        async.flushMicrotasks();

        _type(composer, 'thanks #rob');
        async.flushMicrotasks();

        expect(composer.suggestions.value?.query.text, 'rob');
      });
    });
  });

  test('text an app writes with a cursor opens suggestions', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel());

      _type(composer, '#ro');
      async.flushMicrotasks();

      expect(composer.suggestions.value?.query.text, 'ro');
    });
  });
}

StreamMessageComposerController _composer(
  FakeChannel channel, {
  String text = '',
  bool draftsEnabled = false,
}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    config: StreamMessageComposerConfig(draftsEnabled: draftsEnabled, autocompleteTriggers: const [_TagTrigger()]),
    value: MessageComposerValue(text: text),
  );
  addTearDown(composer.dispose);
  return composer;
}

// Types [text], with the cursor at the end.
void _type(StreamMessageComposerController composer, String text) {
  composer.textEditingValue = TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: text.length),
  );
}

// Suggests the tags that start with what is typed after `#`.
final class _TagTrigger extends StreamAutocompleteTrigger<String> {
  const _TagTrigger() : super(character: '#');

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
  }
}
