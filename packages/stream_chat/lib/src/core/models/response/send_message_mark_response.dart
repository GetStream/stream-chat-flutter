import 'package:freezed_annotation/freezed_annotation.dart';

import '../message_mark.dart';

part 'send_message_mark_response.freezed.dart';

/// The result of marking a message.
///
/// See also:
///
///  * [StreamChatClient.sendMessageMark], which returns it.
@freezed
class SendMessageMarkResponse with _$SendMessageMarkResponse {
  /// Creates a new [SendMessageMarkResponse].
  const SendMessageMarkResponse({
    required this.duration,
    required this.mark,
    required this.created,
  });

  /// How long the request took to handle, such as `4.21ms`.
  @override
  final String duration;

  /// The mark on the message.
  ///
  /// When the user had already marked the message with this type, this is the
  /// existing mark.
  @override
  final MessageMark mark;

  /// Whether this call marked the message.
  ///
  /// False when the user had already marked the message with this type, or
  /// when the user is its author.
  @override
  final bool created;
}
