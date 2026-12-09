import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_chat_persistence/src/codec/mark_codec.dart';

import 'stored_format.dart';

void main() {
  final group = MarkGroup(
    count: 2,
    latestBy: [MessageMarker(userId: 'bob', createdAt: DateTime.utc(2026, 1, 2))],
  );
  final ownMark = OwnMark(type: MessageMarkType.played, createdAt: DateTime.utc(2026, 1, 3));

  test('MarkGroupData.toData writes the count and the latest markers', () {
    expectStored(group.toData(), {
      'count': 2,
      'latest_by': [
        {'user_id': 'bob', 'created_at': '2026-01-02T00:00:00.000Z'},
      ],
    });
  });

  test('markGroupFromData reads back the group written by toData', () {
    expect(markGroupFromData(group.toData()), group);
  });

  test('markGroupFromData reads a group without a count or markers as empty', () {
    expect(markGroupFromData(const {}), const MarkGroup());
  });

  test('OwnMarkData.toData writes the type and the date', () {
    expectStored(ownMark.toData(), {'type': 'played', 'created_at': '2026-01-03T00:00:00.000Z'});
  });

  test('ownMarkFromData reads back the mark written by toData', () {
    expect(ownMarkFromData(ownMark.toData()), ownMark);
  });
}
