import 'package:stream_chat/stream_chat.dart';

/// Writes a [PollOption] in the format the local database stores.
extension PollOptionData on PollOption {
  /// Serializes this option, leaving out an id and translations that are null.
  Map<String, Object?> toData() => {
    'id': ?id,
    'text': text,
    'text_i18n': ?textI18n,
    'custom': custom,
  };
}

/// Reads a [PollOption] written by [PollOptionData.toData].
PollOption pollOptionFromData(Map<String, Object?> data) => PollOption(
  id: data['id'] as String?,
  text: data['text']! as String,
  textI18n: (data['text_i18n'] as Map<String, Object?>?)?.map((key, text) => MapEntry(key, text! as String)),
  custom: (data['custom'] as Map<String, Object?>?) ?? const {},
);
