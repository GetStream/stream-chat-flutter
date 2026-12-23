import 'package:freezed_annotation/freezed_annotation.dart';

part 'block_user_response.freezed.dart';

/// The result of blocking a user.
///
/// See also:
///
///  * [StreamChatClient.blockUser], which returns it.
@freezed
class BlockUserResponse with _$BlockUserResponse {
  /// Creates a new [BlockUserResponse].
  const BlockUserResponse({
    required this.duration,
    required this.blockedByUserId,
    required this.blockedUserId,
    required this.createdAt,
  });

  /// How long the request took to handle, such as `4.21ms`.
  final String duration;

  /// The id of the user who placed the block.
  final String blockedByUserId;

  /// The id of the blocked user.
  final String blockedUserId;

  /// The time the block was placed.
  final DateTime createdAt;
}
