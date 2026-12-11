// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_with_channel_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageWithChannelResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as MessageWithChannelResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageWithChannelResponse &&
            const DeepCollectionEquality().equals(
              other.attachments,
              _this.attachments,
            ) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.command, _this.command) || other.command == _this.command) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt) &&
            (identical(other.deletedForMe, _this.deletedForMe) || other.deletedForMe == _this.deletedForMe) &&
            (identical(other.deletedReplyCount, _this.deletedReplyCount) ||
                other.deletedReplyCount == _this.deletedReplyCount) &&
            (identical(other.draft, _this.draft) || other.draft == _this.draft) &&
            (identical(other.html, _this.html) || other.html == _this.html) &&
            const DeepCollectionEquality().equals(other.i18n, _this.i18n) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            const DeepCollectionEquality().equals(
              other.imageLabels,
              _this.imageLabels,
            ) &&
            const DeepCollectionEquality().equals(
              other.latestReactions,
              _this.latestReactions,
            ) &&
            const DeepCollectionEquality().equals(
              other.markGroups,
              _this.markGroups,
            ) &&
            (identical(other.member, _this.member) || other.member == _this.member) &&
            (identical(other.mentionedChannel, _this.mentionedChannel) ||
                other.mentionedChannel == _this.mentionedChannel) &&
            const DeepCollectionEquality().equals(
              other.mentionedChannelMembers,
              _this.mentionedChannelMembers,
            ) &&
            const DeepCollectionEquality().equals(
              other.mentionedGroupIds,
              _this.mentionedGroupIds,
            ) &&
            const DeepCollectionEquality().equals(
              other.mentionedGroups,
              _this.mentionedGroups,
            ) &&
            (identical(other.mentionedHere, _this.mentionedHere) || other.mentionedHere == _this.mentionedHere) &&
            const DeepCollectionEquality().equals(
              other.mentionedRoles,
              _this.mentionedRoles,
            ) &&
            const DeepCollectionEquality().equals(
              other.mentionedUsers,
              _this.mentionedUsers,
            ) &&
            (identical(
                  other.messageTextUpdatedAt,
                  _this.messageTextUpdatedAt,
                ) ||
                other.messageTextUpdatedAt == _this.messageTextUpdatedAt) &&
            (identical(other.mml, _this.mml) || other.mml == _this.mml) &&
            (identical(other.moderation, _this.moderation) || other.moderation == _this.moderation) &&
            const DeepCollectionEquality().equals(
              other.ownMarks,
              _this.ownMarks,
            ) &&
            const DeepCollectionEquality().equals(
              other.ownReactions,
              _this.ownReactions,
            ) &&
            (identical(other.parentId, _this.parentId) || other.parentId == _this.parentId) &&
            (identical(other.pinExpires, _this.pinExpires) || other.pinExpires == _this.pinExpires) &&
            (identical(other.pinned, _this.pinned) || other.pinned == _this.pinned) &&
            (identical(other.pinnedAt, _this.pinnedAt) || other.pinnedAt == _this.pinnedAt) &&
            (identical(other.pinnedBy, _this.pinnedBy) || other.pinnedBy == _this.pinnedBy) &&
            (identical(other.poll, _this.poll) || other.poll == _this.poll) &&
            (identical(other.pollId, _this.pollId) || other.pollId == _this.pollId) &&
            (identical(other.quotedMessage, _this.quotedMessage) || other.quotedMessage == _this.quotedMessage) &&
            (identical(other.quotedMessageId, _this.quotedMessageId) ||
                other.quotedMessageId == _this.quotedMessageId) &&
            const DeepCollectionEquality().equals(
              other.reactionCounts,
              _this.reactionCounts,
            ) &&
            const DeepCollectionEquality().equals(
              other.reactionGroups,
              _this.reactionGroups,
            ) &&
            const DeepCollectionEquality().equals(
              other.reactionScores,
              _this.reactionScores,
            ) &&
            (identical(other.reminder, _this.reminder) || other.reminder == _this.reminder) &&
            (identical(other.replyCount, _this.replyCount) || other.replyCount == _this.replyCount) &&
            const DeepCollectionEquality().equals(
              other.restrictedVisibility,
              _this.restrictedVisibility,
            ) &&
            (identical(other.shadowed, _this.shadowed) || other.shadowed == _this.shadowed) &&
            (identical(other.sharedLocation, _this.sharedLocation) || other.sharedLocation == _this.sharedLocation) &&
            (identical(other.showInChannel, _this.showInChannel) || other.showInChannel == _this.showInChannel) &&
            (identical(other.silent, _this.silent) || other.silent == _this.silent) &&
            (identical(other.text, _this.text) || other.text == _this.text) &&
            const DeepCollectionEquality().equals(
              other.threadParticipants,
              _this.threadParticipants,
            ) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as MessageWithChannelResponse;
    return Object.hashAll([
      runtimeType,
      const DeepCollectionEquality().hash(_this.attachments),
      _this.channel,
      _this.cid,
      _this.command,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.deletedAt,
      _this.deletedForMe,
      _this.deletedReplyCount,
      _this.draft,
      _this.html,
      const DeepCollectionEquality().hash(_this.i18n),
      _this.id,
      const DeepCollectionEquality().hash(_this.imageLabels),
      const DeepCollectionEquality().hash(_this.latestReactions),
      const DeepCollectionEquality().hash(_this.markGroups),
      _this.member,
      _this.mentionedChannel,
      const DeepCollectionEquality().hash(_this.mentionedChannelMembers),
      const DeepCollectionEquality().hash(_this.mentionedGroupIds),
      const DeepCollectionEquality().hash(_this.mentionedGroups),
      _this.mentionedHere,
      const DeepCollectionEquality().hash(_this.mentionedRoles),
      const DeepCollectionEquality().hash(_this.mentionedUsers),
      _this.messageTextUpdatedAt,
      _this.mml,
      _this.moderation,
      const DeepCollectionEquality().hash(_this.ownMarks),
      const DeepCollectionEquality().hash(_this.ownReactions),
      _this.parentId,
      _this.pinExpires,
      _this.pinned,
      _this.pinnedAt,
      _this.pinnedBy,
      _this.poll,
      _this.pollId,
      _this.quotedMessage,
      _this.quotedMessageId,
      const DeepCollectionEquality().hash(_this.reactionCounts),
      const DeepCollectionEquality().hash(_this.reactionGroups),
      const DeepCollectionEquality().hash(_this.reactionScores),
      _this.reminder,
      _this.replyCount,
      const DeepCollectionEquality().hash(_this.restrictedVisibility),
      _this.shadowed,
      _this.sharedLocation,
      _this.showInChannel,
      _this.silent,
      _this.text,
      const DeepCollectionEquality().hash(_this.threadParticipants),
      _this.type,
      _this.updatedAt,
      _this.user,
    ]);
  }

  @override
  String toString() {
    final _this = this as MessageWithChannelResponse;
    return 'MessageWithChannelResponse(attachments: ${_this.attachments}, channel: ${_this.channel}, cid: ${_this.cid}, command: ${_this.command}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, deletedAt: ${_this.deletedAt}, deletedForMe: ${_this.deletedForMe}, deletedReplyCount: ${_this.deletedReplyCount}, draft: ${_this.draft}, html: ${_this.html}, i18n: ${_this.i18n}, id: ${_this.id}, imageLabels: ${_this.imageLabels}, latestReactions: ${_this.latestReactions}, markGroups: ${_this.markGroups}, member: ${_this.member}, mentionedChannel: ${_this.mentionedChannel}, mentionedChannelMembers: ${_this.mentionedChannelMembers}, mentionedGroupIds: ${_this.mentionedGroupIds}, mentionedGroups: ${_this.mentionedGroups}, mentionedHere: ${_this.mentionedHere}, mentionedRoles: ${_this.mentionedRoles}, mentionedUsers: ${_this.mentionedUsers}, messageTextUpdatedAt: ${_this.messageTextUpdatedAt}, mml: ${_this.mml}, moderation: ${_this.moderation}, ownMarks: ${_this.ownMarks}, ownReactions: ${_this.ownReactions}, parentId: ${_this.parentId}, pinExpires: ${_this.pinExpires}, pinned: ${_this.pinned}, pinnedAt: ${_this.pinnedAt}, pinnedBy: ${_this.pinnedBy}, poll: ${_this.poll}, pollId: ${_this.pollId}, quotedMessage: ${_this.quotedMessage}, quotedMessageId: ${_this.quotedMessageId}, reactionCounts: ${_this.reactionCounts}, reactionGroups: ${_this.reactionGroups}, reactionScores: ${_this.reactionScores}, reminder: ${_this.reminder}, replyCount: ${_this.replyCount}, restrictedVisibility: ${_this.restrictedVisibility}, shadowed: ${_this.shadowed}, sharedLocation: ${_this.sharedLocation}, showInChannel: ${_this.showInChannel}, silent: ${_this.silent}, text: ${_this.text}, threadParticipants: ${_this.threadParticipants}, type: ${_this.type}, updatedAt: ${_this.updatedAt}, user: ${_this.user})';
  }
}
