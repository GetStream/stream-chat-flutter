import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../message_composer/fake_chat.dart';

/// A composer on [channel] holding [text], disposed when the test ends.
StreamMessageComposerController composerWith(FakeChannel channel, {String text = ''}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    value: MessageComposerValue(text: text),
  );
  addTearDown(composer.dispose);
  return composer;
}

/// What was typed after the last [trigger] in the composer's text.
String typedAfter(StreamMessageComposerController composer, String trigger) {
  final text = composer.value.text;
  return text.substring(text.lastIndexOf(trigger) + trigger.length);
}

/// The options [source] offers for what was typed after the last [trigger].
Future<List<StreamMessageComposerAutocompleteOption>> searchAfter(
  StreamMessageComposerController composer,
  StreamMessageComposerAutocompleteSource source,
  String trigger,
) {
  final query = StreamMessageComposerAutocompleteQuery(
    text: typedAfter(composer, trigger),
    channel: composer.channel,
    value: composer.value,
  );
  return source.search(query);
}
