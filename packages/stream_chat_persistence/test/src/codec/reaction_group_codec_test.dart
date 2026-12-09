import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_chat_persistence/src/codec/reaction_group_codec.dart';

import 'stored_format.dart';

void main() {
  final group = ReactionGroup(
    count: 10,
    sumScores: 50,
    firstReactionAt: DateTime.utc(2023, 10, 26, 10),
    lastReactionAt: DateTime.utc(2023, 10, 26, 12),
  );

  test('ReactionGroupData.toData writes snake_case keys and ISO-8601 dates', () {
    expectStored(group.toData(), {
      'count': 10,
      'sum_scores': 50,
      'first_reaction_at': '2023-10-26T10:00:00.000Z',
      'last_reaction_at': '2023-10-26T12:00:00.000Z',
    });
  });

  test('reactionGroupFromData reads back the group written by toData', () {
    expect(reactionGroupFromData(group.toData()), group);
  });

  test('reactionGroupFromData reads a missing count and score as zero', () {
    final stored = reactionGroupFromData(const {
      'first_reaction_at': '2023-10-26T10:00:00.000Z',
      'last_reaction_at': '2023-10-26T12:00:00.000Z',
    });

    expect(stored.count, 0);
    expect(stored.sumScores, 0);
  });
}
