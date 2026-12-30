import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';

/// A composer on [channel] holding [text], disposed when the test ends.
StreamMessageComposerController composerWith(FakeChannel channel, {String text = ''}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    value: MessageComposerValue(text: text),
  );
  addTearDown(composer.dispose);
  return composer;
}

/// The options [trigger] offers for what was typed after its character.
Future<List<T>> searchAfter<T extends Object>(
  StreamMessageComposerController composer,
  StreamAutocompleteTrigger<T> trigger,
) async {
  final text = composer.value.text;
  final start = text.lastIndexOf(trigger.character) + trigger.character.length;
  final query = StreamAutocompleteQuery(
    text: text.substring(start),
    range: TextRange(start: start, end: text.length),
  );
  return trigger.search(query, composer);
}

/// The default debounce, in milliseconds.
const debounceMs = 300;

/// Just past the default debounce.
const pastDebounce = Duration(milliseconds: debounceMs + 1);

/// A composer with drafts off and [triggers], holding [text].
///
/// It is disposed when the test ends, unless [dispose] is false.
StreamMessageComposerController suggestionsComposer({
  FakeChannel? channel,
  List<StreamAutocompleteTrigger> triggers = StreamMessageComposerConfig.defaultAutocompleteTriggers,
  String text = '',
  bool dispose = true,
}) {
  final composer = StreamMessageComposerController(
    channel: channel ?? FakeChannel(),
    config: StreamMessageComposerConfig(draftsEnabled: false, autocompleteTriggers: triggers),
    value: MessageComposerValue(text: text),
  );
  if (dispose) addTearDown(composer.dispose);
  return composer;
}

/// Types [text], with the cursor at [cursor], or at the end.
void typeText(
  StreamMessageComposerController composer,
  String text, {
  int? cursor,
}) {
  composer.textEditingValue = TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: cursor ?? text.length),
  );
}

/// Suggests tags after [character].
///
/// A search waits for the gate of its query, if any, and throws [error] when
/// it is set. Picking one writes it, unless [writes] is false.
final class TagTrigger extends StreamAutocompleteTrigger<String> {
  TagTrigger({
    super.character = '#',
    super.debounce,
    this.writes = true,
  });

  static const _tags = ['rocket', 'ruby', 'flutter'];

  final bool writes;
  final searched = <String>[];

  /// The message's text as each search saw it.
  final typed = <String>[];
  final gates = <String, Completer<void>>{};
  Error? error;

  @override
  Future<List<String>> search(StreamAutocompleteQuery query, StreamMessageComposerController controller) async {
    searched.add(query.text);
    typed.add(controller.value.text);
    await gates[query.text]?.future;
    if (error case final error?) throw error;
    return [
      for (final tag in _tags)
        if (tag.startsWith(query.text)) tag,
    ];
  }

  @override
  void select(String option, StreamMessageComposerController controller) {
    if (writes) controller.acceptSuggestion(option);
  }
}

/// Suggests after `#` whatever each search's request completes with.
final class ControlledTrigger extends StreamAutocompleteTrigger<String> {
  ControlledTrigger() : super(character: '#');

  final requests = <Completer<List<String>>>[];

  @override
  Future<List<String>> search(StreamAutocompleteQuery query, StreamMessageComposerController controller) {
    final request = Completer<List<String>>();
    requests.add(request);
    return request.future;
  }

  @override
  void select(String option, StreamMessageComposerController controller) {
    controller.acceptSuggestion(option);
  }
}
