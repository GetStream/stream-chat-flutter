import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../message_composer/fake_chat.dart';
import 'autocomplete_helpers.dart';

void main() {
  test("An app's source offers its own options", () async {
    final composer = composerWith(FakeChannel(), text: 'nice :fi');

    final options = await _options(composer);

    expect(options, [const _EmojiOption('🔥')]);
  });
}

const _emojis = _EmojiSource();

// The emoji offered for what was typed after the last `:`.
Future<List<StreamMessageComposerAutocompleteOption>> _options(StreamMessageComposerController composer) {
  return searchAfter(composer, _emojis, ':');
}

final class _EmojiOption extends StreamMessageComposerAutocompleteOption {
  const _EmojiOption(this.emoji);

  final String emoji;

  @override
  bool operator ==(Object other) => other is _EmojiOption && other.emoji == emoji;

  @override
  int get hashCode => emoji.hashCode;
}

// Offers emoji for the name typed after `:`.
final class _EmojiSource extends StreamMessageComposerAutocompleteSource {
  const _EmojiSource();

  static const _emoji = {'fire': '🔥', 'heart': '❤️'};

  @override
  Future<List<StreamMessageComposerAutocompleteOption>> search(StreamMessageComposerAutocompleteQuery query) async {
    return [
      for (final MapEntry(key: name, value: emoji) in _emoji.entries)
        if (name.startsWith(query.text)) _EmojiOption(emoji),
    ];
  }
}
