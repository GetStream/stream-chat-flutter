// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_with_channel_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageWithChannelResponse {
  List<Attachment> get attachments;
  ChannelResponse get channel;
  String get cid;
  String? get command;
  DateTime get createdAt;
  Map<String, Object?> get custom;
  DateTime? get deletedAt;
  bool? get deletedForMe;
  int get deletedReplyCount;
  DraftResponse? get draft;
  String get html;
  Map<String, String>? get i18n;
  String get id;
  Map<String, List<String>>? get imageLabels;
  List<ReactionResponse> get latestReactions;
  Map<String, MarkGroupResponse>? get markGroups;
  ChannelMemberPartialResponse? get member;
  bool get mentionedChannel;
  Map<String, ChannelMemberPartialResponse>? get mentionedChannelMembers;
  List<String>? get mentionedGroupIds;
  List<UserGroupResponse>? get mentionedGroups;
  bool get mentionedHere;
  List<String>? get mentionedRoles;
  List<UserResponse> get mentionedUsers;
  DateTime? get messageTextUpdatedAt;
  String? get mml;
  ModerationV2Response? get moderation;
  List<OwnMarkResponse>? get ownMarks;
  List<ReactionResponse> get ownReactions;
  String? get parentId;
  DateTime? get pinExpires;
  bool get pinned;
  DateTime? get pinnedAt;
  UserResponse? get pinnedBy;
  PollResponseData? get poll;
  String? get pollId;
  MessageResponse? get quotedMessage;
  String? get quotedMessageId;
  Map<String, int> get reactionCounts;
  Map<String, ReactionGroupResponse>? get reactionGroups;
  Map<String, int> get reactionScores;
  ReminderResponseData? get reminder;
  int get replyCount;
  List<String> get restrictedVisibility;
  bool get shadowed;
  SharedLocationResponseData? get sharedLocation;
  bool? get showInChannel;
  bool get silent;
  String get text;
  List<UserResponse>? get threadParticipants;
  String get type;
  DateTime get updatedAt;
  UserResponse get user;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageWithChannelResponse &&
            const DeepCollectionEquality().equals(
              other.attachments,
              attachments,
            ) &&
            (identical(other.channel, channel) || other.channel == channel) &&
            (identical(other.cid, cid) || other.cid == cid) &&
            (identical(other.command, command) || other.command == command) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt) &&
            (identical(other.deletedForMe, deletedForMe) || other.deletedForMe == deletedForMe) &&
            (identical(other.deletedReplyCount, deletedReplyCount) || other.deletedReplyCount == deletedReplyCount) &&
            (identical(other.draft, draft) || other.draft == draft) &&
            (identical(other.html, html) || other.html == html) &&
            const DeepCollectionEquality().equals(other.i18n, i18n) &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(
              other.imageLabels,
              imageLabels,
            ) &&
            const DeepCollectionEquality().equals(
              other.latestReactions,
              latestReactions,
            ) &&
            const DeepCollectionEquality().equals(
              other.markGroups,
              markGroups,
            ) &&
            (identical(other.member, member) || other.member == member) &&
            (identical(other.mentionedChannel, mentionedChannel) || other.mentionedChannel == mentionedChannel) &&
            const DeepCollectionEquality().equals(
              other.mentionedChannelMembers,
              mentionedChannelMembers,
            ) &&
            const DeepCollectionEquality().equals(
              other.mentionedGroupIds,
              mentionedGroupIds,
            ) &&
            const DeepCollectionEquality().equals(
              other.mentionedGroups,
              mentionedGroups,
            ) &&
            (identical(other.mentionedHere, mentionedHere) || other.mentionedHere == mentionedHere) &&
            const DeepCollectionEquality().equals(
              other.mentionedRoles,
              mentionedRoles,
            ) &&
            const DeepCollectionEquality().equals(
              other.mentionedUsers,
              mentionedUsers,
            ) &&
            (identical(other.messageTextUpdatedAt, messageTextUpdatedAt) ||
                other.messageTextUpdatedAt == messageTextUpdatedAt) &&
            (identical(other.mml, mml) || other.mml == mml) &&
            (identical(other.moderation, moderation) || other.moderation == moderation) &&
            const DeepCollectionEquality().equals(other.ownMarks, ownMarks) &&
            const DeepCollectionEquality().equals(
              other.ownReactions,
              ownReactions,
            ) &&
            (identical(other.parentId, parentId) || other.parentId == parentId) &&
            (identical(other.pinExpires, pinExpires) || other.pinExpires == pinExpires) &&
            (identical(other.pinned, pinned) || other.pinned == pinned) &&
            (identical(other.pinnedAt, pinnedAt) || other.pinnedAt == pinnedAt) &&
            (identical(other.pinnedBy, pinnedBy) || other.pinnedBy == pinnedBy) &&
            (identical(other.poll, poll) || other.poll == poll) &&
            (identical(other.pollId, pollId) || other.pollId == pollId) &&
            (identical(other.quotedMessage, quotedMessage) || other.quotedMessage == quotedMessage) &&
            (identical(other.quotedMessageId, quotedMessageId) || other.quotedMessageId == quotedMessageId) &&
            const DeepCollectionEquality().equals(
              other.reactionCounts,
              reactionCounts,
            ) &&
            const DeepCollectionEquality().equals(
              other.reactionGroups,
              reactionGroups,
            ) &&
            const DeepCollectionEquality().equals(
              other.reactionScores,
              reactionScores,
            ) &&
            (identical(other.reminder, reminder) || other.reminder == reminder) &&
            (identical(other.replyCount, replyCount) || other.replyCount == replyCount) &&
            const DeepCollectionEquality().equals(
              other.restrictedVisibility,
              restrictedVisibility,
            ) &&
            (identical(other.shadowed, shadowed) || other.shadowed == shadowed) &&
            (identical(other.sharedLocation, sharedLocation) || other.sharedLocation == sharedLocation) &&
            (identical(other.showInChannel, showInChannel) || other.showInChannel == showInChannel) &&
            (identical(other.silent, silent) || other.silent == silent) &&
            (identical(other.text, text) || other.text == text) &&
            const DeepCollectionEquality().equals(
              other.threadParticipants,
              threadParticipants,
            ) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    const DeepCollectionEquality().hash(attachments),
    channel,
    cid,
    command,
    createdAt,
    const DeepCollectionEquality().hash(custom),
    deletedAt,
    deletedForMe,
    deletedReplyCount,
    draft,
    html,
    const DeepCollectionEquality().hash(i18n),
    id,
    const DeepCollectionEquality().hash(imageLabels),
    const DeepCollectionEquality().hash(latestReactions),
    const DeepCollectionEquality().hash(markGroups),
    member,
    mentionedChannel,
    const DeepCollectionEquality().hash(mentionedChannelMembers),
    const DeepCollectionEquality().hash(mentionedGroupIds),
    const DeepCollectionEquality().hash(mentionedGroups),
    mentionedHere,
    const DeepCollectionEquality().hash(mentionedRoles),
    const DeepCollectionEquality().hash(mentionedUsers),
    messageTextUpdatedAt,
    mml,
    moderation,
    const DeepCollectionEquality().hash(ownMarks),
    const DeepCollectionEquality().hash(ownReactions),
    parentId,
    pinExpires,
    pinned,
    pinnedAt,
    pinnedBy,
    poll,
    pollId,
    quotedMessage,
    quotedMessageId,
    const DeepCollectionEquality().hash(reactionCounts),
    const DeepCollectionEquality().hash(reactionGroups),
    const DeepCollectionEquality().hash(reactionScores),
    reminder,
    replyCount,
    const DeepCollectionEquality().hash(restrictedVisibility),
    shadowed,
    sharedLocation,
    showInChannel,
    silent,
    text,
    const DeepCollectionEquality().hash(threadParticipants),
    type,
    updatedAt,
    user,
  ]);

  @override
  String toString() {
    return 'MessageWithChannelResponse(attachments: $attachments, channel: $channel, cid: $cid, command: $command, createdAt: $createdAt, custom: $custom, deletedAt: $deletedAt, deletedForMe: $deletedForMe, deletedReplyCount: $deletedReplyCount, draft: $draft, html: $html, i18n: $i18n, id: $id, imageLabels: $imageLabels, latestReactions: $latestReactions, markGroups: $markGroups, member: $member, mentionedChannel: $mentionedChannel, mentionedChannelMembers: $mentionedChannelMembers, mentionedGroupIds: $mentionedGroupIds, mentionedGroups: $mentionedGroups, mentionedHere: $mentionedHere, mentionedRoles: $mentionedRoles, mentionedUsers: $mentionedUsers, messageTextUpdatedAt: $messageTextUpdatedAt, mml: $mml, moderation: $moderation, ownMarks: $ownMarks, ownReactions: $ownReactions, parentId: $parentId, pinExpires: $pinExpires, pinned: $pinned, pinnedAt: $pinnedAt, pinnedBy: $pinnedBy, poll: $poll, pollId: $pollId, quotedMessage: $quotedMessage, quotedMessageId: $quotedMessageId, reactionCounts: $reactionCounts, reactionGroups: $reactionGroups, reactionScores: $reactionScores, reminder: $reminder, replyCount: $replyCount, restrictedVisibility: $restrictedVisibility, shadowed: $shadowed, sharedLocation: $sharedLocation, showInChannel: $showInChannel, silent: $silent, text: $text, threadParticipants: $threadParticipants, type: $type, updatedAt: $updatedAt, user: $user)';
  }
}
