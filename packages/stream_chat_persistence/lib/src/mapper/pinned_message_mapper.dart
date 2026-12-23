import 'dart:convert';

import 'package:stream_chat/stream_chat.dart';

import '../codec/attachment_codec.dart';
import '../codec/mark_codec.dart';
import '../codec/message_state_codec.dart';
import '../codec/user_group_codec.dart';
import '../db/drift_chat_database.dart';

/// Useful mapping functions for [PinnedMessageEntity]
extension PinnedMessageEntityX on PinnedMessageEntity {
  /// Maps a [PinnedMessageEntity] into [Message]
  Message toMessage({
    User? user,
    User? pinnedBy,
    List<Reaction>? latestReactions,
    List<Reaction>? ownReactions,
    Message? quotedMessage,
    Poll? poll,
    Draft? draft,
    Location? sharedLocation,
  }) => Message(
    shadowed: shadowed,
    silent: silent,
    latestReactions: latestReactions,
    ownReactions: ownReactions,
    attachments: attachments.map((it) {
      final json = jsonDecode(it);
      return attachmentFromData(json);
    }).toList(),
    custom: custom ?? <String, Object>{},
    cid: channelCid,
    html: html,
    mml: mml,
    deletedReplyCount: deletedReplyCount,
    createdAt: remoteCreatedAt,
    localCreatedAt: localCreatedAt,
    updatedAt: remoteUpdatedAt,
    localUpdatedAt: localUpdatedAt,
    deletedAt: remoteDeletedAt,
    localDeletedAt: localDeletedAt,
    deletedForMe: deletedForMe,
    messageTextUpdatedAt: messageTextUpdatedAt,
    id: id,
    type: type,
    state: messageStateFromData(jsonDecode(state)),
    command: command,
    parentId: parentId,
    quotedMessageId: quotedMessageId,
    quotedMessage: quotedMessage,
    pollId: pollId,
    poll: poll,
    reactionGroups: reactionGroups,
    markGroups: markGroups,
    ownMarks: ownMarks?.map((it) => ownMarkFromData(jsonDecode(it))).toList(),
    replyCount: replyCount,
    showInChannel: showInChannel,
    text: messageText,
    user: user,
    channelRole: channelRole,
    pinned: pinned,
    pinnedAt: pinnedAt,
    pinExpires: pinExpires,
    pinnedBy: pinnedBy,
    mentionedChannel: mentionedChannel,
    mentionedGroupIds: mentionedGroupIds,
    mentionedGroups: mentionedGroups?.map((e) => userGroupFromData(jsonDecode(e))).toList(),
    mentionedHere: mentionedHere,
    mentionedRoles: mentionedRoles,
    mentionedUsers: mentionedUsers.map((e) => User.fromJson(jsonDecode(e))).toList(),
    i18n: i18n,
    restrictedVisibility: restrictedVisibility,
    draft: draft,
    sharedLocation: sharedLocation,
  );
}

/// Useful mapping functions for [Message]
extension PMessageX on Message {
  /// Maps a [Message] into [PinnedMessageEntity]
  PinnedMessageEntity toPinnedEntity({required String cid}) => PinnedMessageEntity(
    id: id,
    attachments: attachments.map((it) => jsonEncode(it.toData())).toList(),
    channelCid: cid,
    type: type,
    parentId: parentId,
    quotedMessageId: quotedMessageId,
    pollId: pollId,
    command: command,
    remoteCreatedAt: remoteCreatedAt,
    localCreatedAt: localCreatedAt,
    shadowed: shadowed,
    silent: silent,
    showInChannel: showInChannel,
    replyCount: replyCount,
    reactionGroups: reactionGroups,
    markGroups: markGroups,
    ownMarks: ownMarks?.map((it) => jsonEncode(it.toData())).toList(),
    mentionedChannel: mentionedChannel,
    mentionedGroupIds: mentionedGroupIds,
    mentionedGroups: mentionedGroups?.map((e) => jsonEncode(e.toData())).toList(),
    mentionedHere: mentionedHere,
    mentionedRoles: mentionedRoles,
    mentionedUsers: mentionedUsers.map(jsonEncode).toList(),
    state: jsonEncode(state.toData()),
    remoteUpdatedAt: remoteUpdatedAt,
    localUpdatedAt: localUpdatedAt,
    custom: custom,
    html: html,
    mml: mml,
    deletedReplyCount: deletedReplyCount,
    userId: user?.id,
    channelRole: channelRole,
    remoteDeletedAt: remoteDeletedAt,
    localDeletedAt: localDeletedAt,
    deletedForMe: deletedForMe,
    messageTextUpdatedAt: messageTextUpdatedAt,
    messageText: text,
    pinned: pinned,
    pinnedAt: pinnedAt,
    pinExpires: pinExpires,
    pinnedByUserId: pinnedBy?.id,
    i18n: i18n,
    restrictedVisibility: restrictedVisibility,
  );
}
