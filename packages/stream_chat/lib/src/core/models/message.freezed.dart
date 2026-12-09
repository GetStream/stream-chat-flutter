// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Message {
  String get id;
  String? get text;
  MessageState get state;
  MessageType get type;
  List<Attachment> get attachments;
  bool? get mentionedChannel;
  List<String>? get mentionedGroupIds;
  List<UserGroup>? get mentionedGroups;
  bool? get mentionedHere;
  List<String>? get mentionedRoles;
  List<User> get mentionedUsers;
  Map<String, ReactionGroup>? get reactionGroups;
  List<Reaction>? get latestReactions;
  List<Reaction>? get ownReactions;
  Map<MessageMarkType, MarkGroup>? get markGroups;
  List<OwnMark>? get ownMarks;
  String? get parentId;
  Message? get quotedMessage;
  String? get _quotedMessageId;
  int? get replyCount;
  List<User>? get threadParticipants;
  bool? get showInChannel;
  bool get silent;
  bool get shadowed;
  String? get command;
  DateTime? get localCreatedAt;
  DateTime? get remoteCreatedAt;
  DateTime? get localUpdatedAt;
  DateTime? get remoteUpdatedAt;
  DateTime? get messageTextUpdatedAt;
  DateTime? get localDeletedAt;
  DateTime? get remoteDeletedAt;
  User? get user;
  bool get pinned;
  DateTime? get pinnedAt;
  DateTime? get pinExpires;
  User? get pinnedBy;
  Poll? get poll;
  String? get _pollId;
  List<String>? get restrictedVisibility;
  Moderation? get moderation;
  Draft? get draft;
  MessageReminder? get reminder;
  String? get channelRole;
  Location? get sharedLocation;
  bool? get deletedForMe;
  Map<String, Object?> get custom;
  String? get cid;
  String? get html;
  String? get mml;
  int? get deletedReplyCount;
  Map<String, String>? get i18n;

  @override
  String toString() {
    return 'Message(id: $id, text: $text, state: $state, type: $type, attachments: $attachments, mentionedChannel: $mentionedChannel, mentionedGroupIds: $mentionedGroupIds, mentionedGroups: $mentionedGroups, mentionedHere: $mentionedHere, mentionedRoles: $mentionedRoles, mentionedUsers: $mentionedUsers, reactionGroups: $reactionGroups, latestReactions: $latestReactions, ownReactions: $ownReactions, markGroups: $markGroups, ownMarks: $ownMarks, parentId: $parentId, quotedMessage: $quotedMessage, _quotedMessageId: $_quotedMessageId, replyCount: $replyCount, threadParticipants: $threadParticipants, showInChannel: $showInChannel, silent: $silent, shadowed: $shadowed, command: $command, localCreatedAt: $localCreatedAt, remoteCreatedAt: $remoteCreatedAt, localUpdatedAt: $localUpdatedAt, remoteUpdatedAt: $remoteUpdatedAt, messageTextUpdatedAt: $messageTextUpdatedAt, localDeletedAt: $localDeletedAt, remoteDeletedAt: $remoteDeletedAt, user: $user, pinned: $pinned, pinnedAt: $pinnedAt, pinExpires: $pinExpires, pinnedBy: $pinnedBy, poll: $poll, _pollId: $_pollId, restrictedVisibility: $restrictedVisibility, moderation: $moderation, draft: $draft, reminder: $reminder, channelRole: $channelRole, sharedLocation: $sharedLocation, deletedForMe: $deletedForMe, custom: $custom, cid: $cid, html: $html, mml: $mml, deletedReplyCount: $deletedReplyCount, i18n: $i18n)';
  }
}
