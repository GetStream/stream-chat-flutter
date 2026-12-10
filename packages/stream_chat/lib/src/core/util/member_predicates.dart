import '../models/member.dart';

/// Predicates over a [Member] used by the channel state management.
extension MemberPredicates on Member {
  /// Whether the member takes part in the channel.
  ///
  /// True unless the member was invited and rejected the invite. A pending
  /// invite counts as taking part.
  bool get isActive => !invited || inviteRejectedAt == null;
}
