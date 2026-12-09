import 'package:stream_chat/stream_chat.dart';

/// Writes a [UserGroup] in the format the local database stores.
extension UserGroupData on UserGroup {
  /// Serializes this group, its members included, leaving out the fields that
  /// are null.
  Map<String, Object?> toData() => {
    'created_at': createdAt.toIso8601String(),
    'created_by': ?createdBy,
    'description': ?description,
    'id': id,
    'members': ?members?.map((it) => it.toData()).toList(),
    'name': name,
    'team_id': ?teamId,
    'updated_at': updatedAt.toIso8601String(),
  };
}

/// Reads a [UserGroup] written by [UserGroupData.toData].
///
/// A group stored without members has no member list.
UserGroup userGroupFromData(Map<String, Object?> data) => UserGroup(
  createdAt: DateTime.parse(data['created_at']! as String),
  createdBy: data['created_by'] as String?,
  description: data['description'] as String?,
  id: data['id']! as String,
  members: (data['members'] as List<Object?>?)
      ?.map((it) => userGroupMemberFromData(it! as Map<String, Object?>))
      .toList(),
  name: data['name']! as String,
  teamId: data['team_id'] as String?,
  updatedAt: DateTime.parse(data['updated_at']! as String),
);

/// Writes a [UserGroupMember] in the format the local database stores.
extension UserGroupMemberData on UserGroupMember {
  /// Serializes this membership: the group, the user, whether they are an
  /// admin and when they joined.
  Map<String, Object?> toData() => {
    'created_at': createdAt.toIso8601String(),
    'group_id': groupId,
    'is_admin': isAdmin,
    'user_id': userId,
  };
}

/// Reads a [UserGroupMember] written by [UserGroupMemberData.toData].
UserGroupMember userGroupMemberFromData(Map<String, Object?> data) => UserGroupMember(
  createdAt: DateTime.parse(data['created_at']! as String),
  groupId: data['group_id']! as String,
  isAdmin: data['is_admin']! as bool,
  userId: data['user_id']! as String,
);
