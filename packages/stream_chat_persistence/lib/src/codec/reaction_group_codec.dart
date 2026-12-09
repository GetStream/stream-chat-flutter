import 'package:stream_chat/stream_chat.dart';

/// Writes a [ReactionGroup] in the format the local database stores.
extension ReactionGroupData on ReactionGroup {
  /// Serializes this group's count, score sum and first and last dates.
  Map<String, Object?> toData() => {
    'count': count,
    'sum_scores': sumScores,
    'first_reaction_at': firstReactionAt.toIso8601String(),
    'last_reaction_at': lastReactionAt.toIso8601String(),
  };
}

/// Reads a [ReactionGroup] written by [ReactionGroupData.toData].
///
/// A missing count or score reads as zero, and a missing date as now.
ReactionGroup reactionGroupFromData(Map<String, Object?> data) => ReactionGroup(
  count: (data['count'] as num?)?.toInt() ?? 0,
  sumScores: (data['sum_scores'] as num?)?.toInt() ?? 0,
  firstReactionAt: switch (data['first_reaction_at']) {
    final String date => DateTime.parse(date),
    _ => null,
  },
  lastReactionAt: switch (data['last_reaction_at']) {
    final String date => DateTime.parse(date),
    _ => null,
  },
);
