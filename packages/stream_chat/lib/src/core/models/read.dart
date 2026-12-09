import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'message.dart';
import 'user.dart';

part 'read.freezed.dart';

/// The class that defines a read event
@freezed
class Read with _$Read {
  /// Creates a read state.
  ///
  /// A read state created without [unreadMessages] has none.
  const Read({
    required this.lastRead,
    required this.user,
    this.lastReadMessageId,
    int? unreadMessages,
    this.lastDeliveredAt,
    this.lastDeliveredMessageId,
  }) : unreadMessages = unreadMessages ?? 0;

  /// Date of the read event
  @override
  final DateTime lastRead;

  /// User who sent the event
  @override
  final User user;

  /// Number of unread messages
  @override
  final int unreadMessages;

  /// The id of the last read message
  @override
  final String? lastReadMessageId;

  /// Date of the last delivered message
  @override
  final DateTime? lastDeliveredAt;

  /// The id of the last delivered message
  @override
  final String? lastDeliveredMessageId;

  /// Creates a new [Read] which is the merge of this and [other].
  ///
  /// The values of [other] win, except the last read message id and the last
  /// delivery, which this read keeps where [other] has none.
  Read merge(Read? other) {
    if (other == null) return this;

    return Read(
      lastRead: other.lastRead,
      lastReadMessageId: other.lastReadMessageId ?? lastReadMessageId,
      user: other.user,
      unreadMessages: other.unreadMessages,
      lastDeliveredAt: other.lastDeliveredAt ?? lastDeliveredAt,
      lastDeliveredMessageId: other.lastDeliveredMessageId ?? lastDeliveredMessageId,
    );
  }
}

/// Helper extension methods for [Iterable]<[Read]>.
///
/// Adds methods to easily query reads for specific users or messages.
extension ReadIterableExtension on Iterable<Read> {
  /// Returns the [Read] for the given [userId], or null if not found.
  Read? userReadOf({String? userId}) {
    if (userId == null) return null;
    return firstWhereOrNull((read) => read.user.id == userId);
  }

  /// Returns the list of [Read]s that have marked the given [message] as read.
  ///
  /// The [Read] is considered to have read the message if:
  /// - The read user is not the sender of the message.
  /// - The read's lastRead is after or equal to the message's createdAt.
  List<Read> readsOf({required Message message}) {
    final sender = message.user;
    if (sender == null) return <Read>[];

    return where((read) {
      if (read.user.id == sender.id) return false;
      if (read.lastRead.isBefore(message.createdAt)) return false;

      return true;
    }).toList();
  }

  /// Returns the list of [Read]s that have marked the given [message] as
  /// delivered.
  ///
  /// The [Read] is considered to have received the message if:
  /// - The read user is not the sender of the message.
  /// - The read contains a non-null lastDeliveredAt that is after or equal to
  ///   the message's createdAt, OR the user has already read the message.
  List<Read> deliveriesOf({required Message message}) {
    final sender = message.user;
    if (sender == null) return <Read>[];

    return where((read) {
      if (read.user.id == sender.id) return false;

      // Early check if the message is already read by the user.
      //
      // This covers the case where lastDeliveredAt is null but the message
      // has already been read.
      final lastReadAt = read.lastRead;
      if (!lastReadAt.isBefore(message.createdAt)) return true;

      final lastDeliveredAt = read.lastDeliveredAt;
      if (lastDeliveredAt == null) return false;

      if (lastDeliveredAt.isBefore(message.createdAt)) return false;

      return true;
    }).toList();
  }
}
