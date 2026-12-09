import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_chat_persistence/src/codec/user_group_codec.dart';

import 'stored_format.dart';

void main() {
  UserGroup group({List<UserGroupMember>? members}) => UserGroup(
    createdAt: DateTime.utc(2024, 1, 1),
    createdBy: 'creator-id',
    description: 'Engineering team',
    id: 'g1',
    members: members,
    name: 'Group 1',
    teamId: 'team-1',
    updatedAt: DateTime.utc(2024, 1, 2),
  );

  final member = UserGroupMember(createdAt: DateTime.utc(2024, 1, 3), groupId: 'g1', isAdmin: true, userId: 'user-1');

  test('UserGroupData.toData writes snake_case keys, ISO dates and nested members', () {
    expectStored(group(members: [member]).toData(), {
      'created_at': '2024-01-01T00:00:00.000Z',
      'created_by': 'creator-id',
      'description': 'Engineering team',
      'id': 'g1',
      'members': [
        {'created_at': '2024-01-03T00:00:00.000Z', 'group_id': 'g1', 'is_admin': true, 'user_id': 'user-1'},
      ],
      'name': 'Group 1',
      'team_id': 'team-1',
      'updated_at': '2024-01-02T00:00:00.000Z',
    });
  });

  test('UserGroupData.toData leaves out the fields that are null', () {
    final group = UserGroup(createdAt: DateTime.utc(2024), id: 'g1', name: 'Group 1', updatedAt: DateTime.utc(2024));

    expect(group.toData().keys, unorderedEquals(['created_at', 'id', 'name', 'updated_at']));
  });

  test('UserGroupData.toData keeps an empty member list', () {
    expect(group(members: const []).toData()['members'], isEmpty);
  });

  test('userGroupFromData reads back the group written by toData', () {
    final stored = group(members: [member]);

    expect(userGroupFromData(stored.toData()), stored);
  });

  test('userGroupFromData reads back an empty member list as empty', () {
    expect(userGroupFromData(group(members: const []).toData()).members, isEmpty);
  });

  test('userGroupFromData reads a group stored without members as having no member list', () {
    final group = userGroupFromData(const {
      'created_at': '2024-01-01T00:00:00.000Z',
      'id': 'g1',
      'name': 'Group 1',
      'updated_at': '2024-01-02T00:00:00.000Z',
    });

    expect(group.members, isNull);
  });

  test('UserGroupMemberData.toData writes snake_case keys and an ISO date', () {
    expectStored(member.toData(), {
      'created_at': '2024-01-03T00:00:00.000Z',
      'group_id': 'g1',
      'is_admin': true,
      'user_id': 'user-1',
    });
  });

  test('userGroupMemberFromData reads back the member written by toData', () {
    expect(userGroupMemberFromData(member.toData()), member);
  });
}
