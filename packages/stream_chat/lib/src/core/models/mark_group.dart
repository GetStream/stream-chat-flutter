import 'package:freezed_annotation/freezed_annotation.dart';

part 'mark_group.freezed.dart';

/// The users who marked a message with one mark type.
@freezed
final class MarkGroup with _$MarkGroup {
  /// Creates a new [MarkGroup].
  const MarkGroup({
    this.count = 0,
    this.latestBy = const [],
  });

  /// The number of users who marked the message.
  @override
  final int count;

  /// The users who marked the message most recently, newest first.
  ///
  /// Holds at most the latest 100 users, so it can be shorter than [count].
  @override
  final List<MessageMarker> latestBy;
}

/// A user who marked a message, and when.
@freezed
final class MessageMarker with _$MessageMarker {
  /// Creates a new [MessageMarker].
  const MessageMarker({
    required this.userId,
    required this.createdAt,
  });

  /// The ID of the user who marked the message.
  @override
  final String userId;

  /// When the user marked the message.
  @override
  final DateTime createdAt;
}
