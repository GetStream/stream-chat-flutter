import 'package:freezed_annotation/freezed_annotation.dart';

part 'transcribe_message_response.freezed.dart';

/// The result of asking for a message's voice recordings to be transcribed.
///
/// See also:
///
///  * [StreamChatClient.transcribeMessage] and [Channel.transcribeMessage],
///    which return it.
@freezed
class TranscribeMessageResponse with _$TranscribeMessageResponse {
  /// Creates a new [TranscribeMessageResponse].
  const TranscribeMessageResponse({
    required this.duration,
  });

  /// How long the request took to handle, such as `4.21ms`.
  @override
  final String duration;
}
