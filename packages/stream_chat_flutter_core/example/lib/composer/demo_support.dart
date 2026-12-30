import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

/// The example's composer settings: the SDK's triggers, and `:` for emoji.
const demoComposerConfig = StreamMessageComposerConfig(
  autocompleteTriggers: [...StreamMessageComposerConfig.defaultAutocompleteTriggers, EmojiSuggestionTrigger()],
);

/// A one-second silent voice message, standing in for a recorder's output.
Attachment silentVoiceRecording() {
  final bytes = _silentWav(seconds: 1);
  return Attachment(
    type: AttachmentType.voiceRecording,
    file: AttachmentFile(size: bytes.length, bytes: bytes, name: 'voice-${DateTime.now().millisecondsSinceEpoch}.wav'),
    custom: const {
      'duration': 1.0,
      'waveform_data': [0.2, 0.5, 0.8, 0.5, 0.2],
    },
  );
}

Uint8List _silentWav({required int seconds}) {
  const sampleRate = 8000;
  final dataLength = sampleRate * 2 * seconds;
  final header = ByteData(44)
    ..setUint32(0, 0x52494646) // RIFF
    ..setUint32(4, 36 + dataLength, Endian.little)
    ..setUint32(8, 0x57415645) // WAVE
    ..setUint32(12, 0x666d7420) // fmt
    ..setUint32(16, 16, Endian.little)
    ..setUint16(20, 1, Endian.little)
    ..setUint16(22, 1, Endian.little)
    ..setUint32(24, sampleRate, Endian.little)
    ..setUint32(28, sampleRate * 2, Endian.little)
    ..setUint16(32, 2, Endian.little)
    ..setUint16(34, 16, Endian.little)
    ..setUint32(36, 0x64617461) // data
    ..setUint32(40, dataLength, Endian.little);
  return Uint8List.fromList([...header.buffer.asUint8List(), ...Uint8List(dataLength)]);
}

/// A small image attachment, so attachments can be tried without a picker.
Attachment sampleImage() {
  final bytes = base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==',
  );
  return Attachment(
    type: AttachmentType.image,
    file: AttachmentFile(size: bytes.length, bytes: bytes, name: 'sample-${DateTime.now().microsecondsSinceEpoch}.png'),
  );
}

/// An emoji, offered for the name typed after `:`.
final class EmojiOption {
  /// Creates the option of [emoji], named [name].
  const EmojiOption(this.name, this.emoji);

  /// The name typed to find it, such as `fire`.
  final String name;

  /// The emoji itself.
  final String emoji;
}

/// An app's own suggestion trigger: emoji for the name typed after `:`.
final class EmojiSuggestionTrigger extends StreamAutocompleteTrigger<EmojiOption> {
  /// Creates the emoji trigger.
  const EmojiSuggestionTrigger() : super(character: ':', onlyAfterSpace: true, minQueryLength: 2);

  static const _emoji = {'smile': '😄', 'heart': '❤️', 'fire': '🔥', 'thumbsup': '👍', 'tada': '🎉', 'rocket': '🚀'};

  @override
  List<EmojiOption> search(StreamAutocompleteQuery query, StreamMessageComposerController controller) {
    return [
      for (final MapEntry(key: name, value: emoji) in _emoji.entries)
        if (name.startsWith(query.text)) EmojiOption(name, emoji),
    ];
  }

  /// Writes the emoji in place of the `:` and the name.
  @override
  void select(EmojiOption option, StreamMessageComposerController controller) {
    controller.acceptSuggestion(option.emoji, keepTrigger: false);
  }
}
