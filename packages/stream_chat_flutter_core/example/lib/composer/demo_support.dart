import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

/// Whether the demo's interceptor changes messages.
///
/// When on, sent text gets a ` [sent via hook]` suffix and saved drafts get a
/// `[draft via hook] ` prefix, so it is visible that every path runs it.
final hooksEnabled = ValueNotifier<bool>(false);

/// How many times the custom composer has rebuilt.
///
/// A test reads it to check that typing does not rebuild the composer.
final composerBuilds = ValueNotifier<int>(0);

/// The composer settings every controller in the example starts from.
const demoComposerConfig = StreamMessageComposerConfig(
  interceptors: [DemoInterceptor()],
);

/// Marks sent messages and saved drafts while [hooksEnabled] is on.
final class DemoInterceptor extends StreamMessageComposerInterceptor {
  /// Creates the demo's interceptor.
  const DemoInterceptor();

  @override
  Message onSend(MessageComposerSendDetails details) {
    final message = details.message;
    if (!hooksEnabled.value) return message;
    final text = message.text ?? '';
    if (text.endsWith('[sent via hook]')) return message;
    return message.copyWith(text: '$text [sent via hook]');
  }

  @override
  Message onSaveDraft(MessageComposerDraftDetails details) {
    final message = details.message;
    if (!hooksEnabled.value) return message;
    final text = message.text ?? '';
    if (text.startsWith('[draft via hook]')) return message;
    return message.copyWith(text: '[draft via hook] $text');
  }
}

/// A one-second voice message of silence.
///
/// Stands in for what a recorder returns, such as
/// `StreamAudioRecorderController.finishRecord` from `stream_chat_flutter`,
/// so voice messages can be tried on an emulator.
Attachment silentVoiceRecording() {
  final bytes = _silentWav(seconds: 1);
  return Attachment(
    type: AttachmentType.voiceRecording,
    file: AttachmentFile(size: bytes.length, bytes: bytes, name: 'voice-${DateTime.now().millisecondsSinceEpoch}.wav'),
    extraData: const {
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
final class EmojiOption extends StreamMessageComposerAutocompleteOption {
  /// Creates the option of [emoji], named [name].
  const EmojiOption(this.name, this.emoji);

  /// The name typed to find it, such as `fire`.
  final String name;

  /// The emoji itself.
  final String emoji;
}

/// An app's own autocomplete source: emoji for the name typed after `:`.
final class EmojiAutocompleteSource extends StreamMessageComposerAutocompleteSource {
  /// Creates the emoji source.
  const EmojiAutocompleteSource();

  static const _emoji = {'smile': '😄', 'heart': '❤️', 'fire': '🔥', 'thumbsup': '👍', 'tada': '🎉', 'rocket': '🚀'};

  @override
  Future<List<StreamMessageComposerAutocompleteOption>> search(StreamMessageComposerAutocompleteQuery query) async {
    return [
      for (final MapEntry(key: name, value: emoji) in _emoji.entries)
        if (name.startsWith(query.text)) EmojiOption(name, emoji),
    ];
  }
}
