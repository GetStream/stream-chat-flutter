import 'package:collection/collection.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:stream_core/stream_core.dart' show Filter, FilterField, Standard, Sort, SortField;
import 'package:uuid/uuid.dart';

import '../util/extension.dart';
import '../util/message_decoding.dart';
import '../util/serializer.dart';
import 'attachment.dart';
import 'converters/v1_json_converters.dart';
import 'draft.dart';
import 'location.dart';
import 'mark_group.dart';
import 'message_mark.dart';
import 'message_reminder.dart';
import 'message_state.dart';
import 'moderation.dart';
import 'own_mark.dart';
import 'poll.dart';
import 'reaction.dart';
import 'reaction_group.dart';
import 'user.dart';
import 'user_group.dart';

part 'message.g.dart';

class _NullConst {
  const _NullConst();
}

const _nullConst = _NullConst();

/// The class that contains the information about a message.
@JsonSerializable()
class Message extends Equatable {
  /// Constructor used for json serialization.
  Message({
    String? id,
    this.text,
    String type = MessageType.regular,
    this.attachments = const [],
    this.mentionedChannel,
    this.mentionedGroupIds,
    this.mentionedGroups,
    this.mentionedHere,
    this.mentionedRoles,
    this.mentionedUsers = const [],
    this.silent = false,
    this.shadowed = false,
    this.reactionGroups,
    this.latestReactions,
    this.ownReactions,
    this.markGroups,
    this.ownMarks,
    this.parentId,
    this.quotedMessage,
    this._quotedMessageId,
    this.replyCount = 0,
    this.threadParticipants,
    this.showInChannel,
    this.command,
    DateTime? createdAt,
    this.localCreatedAt,
    DateTime? updatedAt,
    this.localUpdatedAt,
    DateTime? deletedAt,
    this.localDeletedAt,
    this.deletedForMe,
    this.messageTextUpdatedAt,
    this.user,
    this.pinned = false,
    this.pinnedAt,
    DateTime? pinExpires,
    this.pinnedBy,
    this.poll,
    this._pollId,
    this.custom = const {},
    this.state = const MessageState.initial(),
    this.i18n,
    this.restrictedVisibility,
    this.moderation,
    this.draft,
    this.reminder,
    this.channelRole,
    this.sharedLocation,
    this.cid,
    this.html,
    this.mml,
    this.deletedReplyCount,
  }) : id = id ?? const Uuid().v4(),
       type = MessageType(type),
       pinExpires = pinExpires?.toUtc(),
       remoteCreatedAt = createdAt,
       remoteUpdatedAt = updatedAt,
       remoteDeletedAt = deletedAt;

  /// Create a new instance from JSON.
  factory Message.fromJson(Map<String, dynamic> json) {
    final data = Serializer.moveToExtraDataFromRoot(json, topLevelFields);
    final message = _$MessageFromJson(data);

    return message
        .copyWith(
          reactionGroups:
              message.reactionGroups ??
              reactionGroupsFromCounts(
                _countsFromJson(data['reaction_counts']),
                _countsFromJson(data['reaction_scores']),
              ),
        )
        .withDerivedState();
  }

  // Reads a map of reaction type to count or score, whatever kind of number
  // each value is.
  static Map<String, int>? _countsFromJson(Object? json) => switch (json) {
    final Map<String, dynamic> counts => {
      for (final MapEntry(:key, :value) in counts.entries)
        if (value is num) key: value.toInt(),
    },
    _ => null,
  };

  /// The message ID. This is either created by Stream or set client side when
  /// the message is added.
  final String id;

  /// The text of this message.
  final String? text;

  /// The current state of the message.
  @JsonKey(includeFromJson: false, includeToJson: false)
  final MessageState state;

  /// The message type.
  @JsonKey(
    includeIfNull: false,
    toJson: MessageType.toJson,
    fromJson: MessageType.fromJson,
  )
  final MessageType type;

  /// The list of attachments, either provided by the user or generated from a
  /// command or as a result of URL scraping.
  @JsonKey(includeIfNull: false)
  final List<Attachment> attachments;

  /// Boolean indicator if the message contains a "@channel" mention.
  @JsonKey(includeIfNull: false)
  final bool? mentionedChannel;

  /// The list of group ids mentioned in the message.
  @JsonKey(includeIfNull: false)
  final List<String>? mentionedGroupIds;

  /// The groups mentioned in the message, resolved from [mentionedGroupIds].
  @JsonKey(includeToJson: false, fromJson: userGroupsFromV1Json)
  final List<UserGroup>? mentionedGroups;

  /// Boolean indicator if the message contains a "@here" mention.
  @JsonKey(includeIfNull: false)
  final bool? mentionedHere;

  /// The list of roles mentioned in the message.
  @JsonKey(includeIfNull: false)
  final List<String>? mentionedRoles;

  /// The list of user mentioned in the message.
  @JsonKey(fromJson: User.fromIdsOrJson, toJson: User.toIds)
  final List<User> mentionedUsers;

  /// A map of reaction types and their corresponding reaction groups.
  @JsonKey(includeToJson: false, fromJson: reactionGroupsFromV1Json)
  final Map<String, ReactionGroup>? reactionGroups;

  /// The latest reactions to the message created by any user.
  @JsonKey(includeToJson: false)
  @ReactionV1JsonConverter()
  final List<Reaction>? latestReactions;

  /// The reactions added to the message by the current user.
  @JsonKey(includeToJson: false)
  @ReactionV1JsonConverter()
  final List<Reaction>? ownReactions;

  static Map<MessageMarkType, MarkGroup>? _markGroupsFromJson(
    Map<String, dynamic>? json,
  ) {
    return json?.map(
      (type, group) => MapEntry(
        MessageMarkType(type),
        MarkGroup.fromJson(group as Map<String, dynamic>),
      ),
    );
  }

  /// The users who marked this message, by mark type.
  ///
  /// Only set on the current user's own messages, and only for types with at
  /// least one mark.
  @JsonKey(includeToJson: false, fromJson: _markGroupsFromJson)
  final Map<MessageMarkType, MarkGroup>? markGroups;

  /// The marks the current user put on this message.
  ///
  /// Only set on other users' messages.
  @JsonKey(includeToJson: false)
  final List<OwnMark>? ownMarks;

  /// The ID of the parent message, if the message is a thread reply.
  final String? parentId;

  /// A quoted reply message.
  @JsonKey(includeToJson: false)
  final Message? quotedMessage;

  final String? _quotedMessageId;

  /// The ID of the quoted message, if the message is a quoted reply.
  String? get quotedMessageId => _quotedMessageId ?? quotedMessage?.id;

  /// Reserved field indicating the number of replies for this message.
  @JsonKey(includeToJson: false)
  final int? replyCount;

  /// Reserved field indicating the thread participants for this message.
  @JsonKey(includeToJson: false)
  final List<User>? threadParticipants;

  /// Check if this message needs to show in the channel.
  final bool? showInChannel;

  /// If true the message is silent.
  final bool silent;

  /// If true the message is shadowed.
  @JsonKey(includeToJson: false)
  final bool shadowed;

  /// A used command name.
  @JsonKey(includeToJson: false)
  final String? command;

  /// Indicates when the message was created.
  ///
  /// Returns the latest between [localCreatedAt] and [remoteCreatedAt].
  /// If both are null, returns [DateTime.now].
  @JsonKey(includeToJson: false)
  DateTime get createdAt => remoteCreatedAt ?? localCreatedAt ?? DateTime.now();

  /// Indicates when the message was created locally.
  @JsonKey(includeToJson: false, includeFromJson: false)
  final DateTime? localCreatedAt;

  /// Indicates when the message was created on the server.
  @JsonKey(includeToJson: false, includeFromJson: false)
  final DateTime? remoteCreatedAt;

  /// Indicates when the message was updated last time.
  ///
  /// Returns the latest between [localUpdatedAt] and [remoteUpdatedAt].
  /// If both are null, returns [createdAt].
  @JsonKey(includeToJson: false)
  DateTime get updatedAt => remoteUpdatedAt ?? localUpdatedAt ?? createdAt;

  /// Indicates when the message was updated locally.
  @JsonKey(includeToJson: false, includeFromJson: false)
  final DateTime? localUpdatedAt;

  /// Indicates when the message was updated on the server.
  @JsonKey(includeToJson: false, includeFromJson: false)
  final DateTime? remoteUpdatedAt;

  /// Indicates when the message was deleted.
  ///
  /// Returns the latest between [localDeletedAt] and [remoteDeletedAt].
  @JsonKey(includeToJson: false)
  DateTime? get deletedAt => remoteDeletedAt ?? localDeletedAt;

  /// Reserved field indicating when the message text was edited.
  @JsonKey(includeToJson: false)
  final DateTime? messageTextUpdatedAt;

  /// Indicates when the message was deleted locally.
  @JsonKey(includeToJson: false, includeFromJson: false)
  final DateTime? localDeletedAt;

  /// Indicates when the message was deleted on the server.
  @JsonKey(includeToJson: false, includeFromJson: false)
  final DateTime? remoteDeletedAt;

  /// User who sent the message.
  @JsonKey(includeToJson: false)
  final User? user;

  /// If true the message is pinned.
  final bool pinned;

  /// Reserved field indicating when the message was pinned.
  @JsonKey(includeToJson: false)
  final DateTime? pinnedAt;

  /// Reserved field indicating when the message will expire.
  ///
  /// If `null` message has no expiry.
  final DateTime? pinExpires;

  /// Reserved field indicating who pinned the message.
  @JsonKey(includeToJson: false)
  final User? pinnedBy;

  /// The poll associated with this message.
  @JsonKey(includeToJson: false)
  @PollV1JsonConverter()
  final Poll? poll;

  /// The ID of the [poll] associated with this message.
  String? get pollId => _pollId ?? poll?.id;
  final String? _pollId;

  /// The list of user ids that should be able to see the message.
  ///
  /// If null or empty, the message is visible to all users.
  /// If populated, only users whose ids are included in this list can see
  /// the message.
  @JsonKey(includeIfNull: false)
  final List<String>? restrictedVisibility;

  static Object? _moderationReadValue(Map<Object?, Object?> json, String key) {
    // For backward compatibility, we fallback to 'moderation_details' key
    // if 'moderation' key is not present.
    return json[key] ?? json['moderation_details'];
  }

  /// The moderation details for this message.
  @JsonKey(includeToJson: false, readValue: _moderationReadValue, fromJson: moderationFromV1Json)
  final Moderation? moderation;

  /// Optional draft message linked to this message.
  ///
  /// This is present when the message is a thread i.e. contains replies.
  @JsonKey(includeToJson: false)
  final Draft? draft;

  /// Optional reminder for this message.
  ///
  /// This is present when a user has set a reminder for this message.
  @JsonKey(includeToJson: false)
  @MessageReminderV1JsonConverter()
  final MessageReminder? reminder;

  static Object? _channelRoleReadValue(Map<Object?, Object?> json, String key) {
    // Extract the channel role from the member object if present.
    final member = json['member'];
    if (member is! Map<String, Object?>) return null;

    final channelRole = member[key].safeCast<String>();
    return channelRole;
  }

  /// The role of the user in the channel the message belongs to.
  @JsonKey(includeToJson: false, readValue: _channelRoleReadValue)
  final String? channelRole;

  /// Optional shared location associated with this message.
  ///
  /// This is used to share a location in a message, allowing users to view the
  /// location on a map.
  @JsonKey(includeIfNull: false)
  @LocationV1JsonConverter()
  final Location? sharedLocation;

  /// Whether the message was deleted only for the current user.
  @JsonKey(includeToJson: false)
  final bool? deletedForMe;

  /// This message's custom data.
  @JsonKey(name: 'extra_data')
  final Map<String, Object?> custom;

  /// The full id of this message's channel, such as `messaging:general`.
  @JsonKey(includeToJson: false)
  final String? cid;

  /// The text of this message rendered as HTML.
  @JsonKey(includeToJson: false)
  final String? html;

  /// The message markup language (MML) source of this message.
  @JsonKey(includeIfNull: false)
  final String? mml;

  /// The number of replies to this message that were deleted.
  @JsonKey(includeToJson: false)
  final int? deletedReplyCount;

  /// A Map of translations.
  @JsonKey(includeToJson: false)
  final Map<String, String>? i18n;

  /// The JSON keys [Message.fromJson] reads into named fields, or leaves out.
  ///
  /// Every other key is kept in [custom].
  static const topLevelFields = [
    'id',
    'text',
    'type',
    'silent',
    'attachments',
    'latest_reactions',
    'shadowed',
    'own_reactions',
    'mark_groups',
    'own_marks',
    'mentioned_channel',
    'mentioned_group_ids',
    'mentioned_groups',
    'mentioned_here',
    'mentioned_roles',
    'mentioned_users',
    'reaction_counts',
    'reaction_scores',
    'reaction_groups',
    'silent',
    'parent_id',
    'quoted_message',
    'quoted_message_id',
    'reply_count',
    'thread_participants',
    'show_in_channel',
    'command',
    'created_at',
    'updated_at',
    'deleted_at',
    'message_text_updated_at',
    'user',
    'pinned',
    'pinned_at',
    'pin_expires',
    'pinned_by',
    'i18n',
    'poll',
    'poll_id',
    'restricted_visibility',
    'moderation',
    'moderation_details',
    'draft',
    'reminder',
    'member',
    'shared_location',
    'deleted_for_me',
    'cid',
    'html',
    'mml',
    'deleted_reply_count',
  ];

  /// Serializes this message to JSON.
  ///
  /// Writes the entries of [custom] at the root, leaving out any named like one
  /// of [topLevelFields].
  Map<String, dynamic> toJson() {
    final message = removeMentionsIfNotIncluded();
    final json = Serializer.moveFromExtraDataToRoot(
      _$MessageToJson(message),
      topLevelFields: topLevelFields,
    );

    // If the message contains command we should append it to the text
    // before sending it.
    if (command case final command? when command.isNotEmpty) {
      json.update('text', (text) => '/$command $text', ifAbsent: () => null);
    }

    return json;
  }

  /// Creates a copy of [Message] with specified attributes overridden.
  Message copyWith({
    String? id,
    String? text,
    String? type,
    List<Attachment>? attachments,
    bool? mentionedChannel,
    List<String>? mentionedGroupIds,
    List<UserGroup>? mentionedGroups,
    bool? mentionedHere,
    List<String>? mentionedRoles,
    List<User>? mentionedUsers,
    bool? silent,
    bool? shadowed,
    Map<String, ReactionGroup>? reactionGroups,
    List<Reaction>? latestReactions,
    List<Reaction>? ownReactions,
    Map<MessageMarkType, MarkGroup>? markGroups,
    List<OwnMark>? ownMarks,
    String? parentId,
    Object? quotedMessage = _nullConst,
    Object? quotedMessageId = _nullConst,
    int? replyCount,
    List<User>? threadParticipants,
    bool? showInChannel,
    String? command,
    DateTime? createdAt,
    DateTime? localCreatedAt,
    DateTime? updatedAt,
    DateTime? localUpdatedAt,
    DateTime? deletedAt,
    DateTime? localDeletedAt,
    DateTime? messageTextUpdatedAt,
    User? user,
    bool? pinned,
    DateTime? pinnedAt,
    Object? pinExpires = _nullConst,
    User? pinnedBy,
    Poll? poll,
    String? pollId,
    Map<String, Object?>? custom,
    MessageState? state,
    Map<String, String>? i18n,
    List<String>? restrictedVisibility,
    Moderation? moderation,
    Object? draft = _nullConst,
    Object? reminder = _nullConst,
    String? channelRole,
    Location? sharedLocation,
    bool? deletedForMe,
    String? cid,
    String? html,
    String? mml,
    int? deletedReplyCount,
  }) {
    assert(() {
      if (pinExpires is! DateTime && pinExpires != null && pinExpires is! _NullConst) {
        throw ArgumentError('`pinExpires` can only be set as DateTime or null');
      }
      return true;
    }(), 'Validate type for pinExpires');

    assert(() {
      if (quotedMessage is! Message && quotedMessage != null && quotedMessage is! _NullConst) {
        throw ArgumentError(
          '`quotedMessage` can only be set as Message or null',
        );
      }
      return true;
    }(), 'Validate type for quotedMessage');

    assert(() {
      if (quotedMessageId is! String && quotedMessageId != null && quotedMessageId is! _NullConst) {
        throw ArgumentError(
          '`quotedMessage` can only be set as String or null',
        );
      }
      return true;
    }(), 'Validate type for quotedMessage');

    return Message(
      id: id ?? this.id,
      text: text ?? this.text,
      type: type ?? this.type,
      attachments: attachments ?? this.attachments,
      mentionedChannel: mentionedChannel ?? this.mentionedChannel,
      mentionedGroupIds: mentionedGroupIds ?? this.mentionedGroupIds,
      mentionedGroups: mentionedGroups ?? this.mentionedGroups,
      mentionedHere: mentionedHere ?? this.mentionedHere,
      mentionedRoles: mentionedRoles ?? this.mentionedRoles,
      mentionedUsers: mentionedUsers ?? this.mentionedUsers,
      silent: silent ?? this.silent,
      shadowed: shadowed ?? this.shadowed,
      reactionGroups: reactionGroups ?? this.reactionGroups,
      latestReactions: latestReactions ?? this.latestReactions,
      ownReactions: ownReactions ?? this.ownReactions,
      markGroups: markGroups ?? this.markGroups,
      ownMarks: ownMarks ?? this.ownMarks,
      parentId: parentId ?? this.parentId,
      quotedMessage: quotedMessage == _nullConst ? this.quotedMessage : quotedMessage as Message?,
      quotedMessageId: quotedMessageId == _nullConst ? _quotedMessageId : quotedMessageId as String?,
      replyCount: replyCount ?? this.replyCount,
      threadParticipants: threadParticipants ?? this.threadParticipants,
      showInChannel: showInChannel ?? this.showInChannel,
      command: command ?? this.command,
      createdAt: createdAt ?? remoteCreatedAt,
      localCreatedAt: localCreatedAt ?? this.localCreatedAt,
      updatedAt: updatedAt ?? remoteUpdatedAt,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? remoteDeletedAt,
      localDeletedAt: localDeletedAt ?? this.localDeletedAt,
      messageTextUpdatedAt: messageTextUpdatedAt ?? this.messageTextUpdatedAt,
      user: user ?? this.user,
      pinned: pinned ?? this.pinned,
      pinnedAt: pinnedAt ?? this.pinnedAt,
      pinExpires: pinExpires == _nullConst ? this.pinExpires : pinExpires as DateTime?,
      pinnedBy: pinnedBy ?? this.pinnedBy,
      poll: poll ?? this.poll,
      pollId: pollId ?? _pollId,
      custom: custom ?? this.custom,
      state: state ?? this.state,
      i18n: i18n ?? this.i18n,
      restrictedVisibility: restrictedVisibility ?? this.restrictedVisibility,
      moderation: moderation ?? this.moderation,
      draft: draft == _nullConst ? this.draft : draft as Draft?,
      reminder: reminder == _nullConst ? this.reminder : reminder as MessageReminder?,
      channelRole: channelRole ?? this.channelRole,
      sharedLocation: sharedLocation ?? this.sharedLocation,
      deletedForMe: deletedForMe ?? this.deletedForMe,
      cid: cid ?? this.cid,
      html: html ?? this.html,
      mml: mml ?? this.mml,
      deletedReplyCount: deletedReplyCount ?? this.deletedReplyCount,
    );
  }

  /// Returns a new [Message] that is a combination of this message and the
  /// given [other] message.
  Message merge(Message other) {
    return copyWith(
      id: other.id,
      text: other.text,
      type: other.type,
      attachments: other.attachments,
      mentionedChannel: other.mentionedChannel,
      mentionedGroupIds: other.mentionedGroupIds,
      mentionedGroups: other.mentionedGroups,
      mentionedHere: other.mentionedHere,
      mentionedRoles: other.mentionedRoles,
      mentionedUsers: other.mentionedUsers,
      silent: other.silent,
      shadowed: other.shadowed,
      reactionGroups: other.reactionGroups,
      latestReactions: other.latestReactions,
      ownReactions: other.ownReactions,
      markGroups: other.markGroups,
      ownMarks: other.ownMarks,
      parentId: other.parentId,
      quotedMessage: other.quotedMessage,
      quotedMessageId: other.quotedMessageId,
      replyCount: other.replyCount,
      threadParticipants: other.threadParticipants,
      showInChannel: other.showInChannel,
      command: other.command,
      createdAt: other.remoteCreatedAt,
      localCreatedAt: other.localCreatedAt,
      updatedAt: other.remoteUpdatedAt,
      localUpdatedAt: other.localUpdatedAt,
      deletedAt: other.remoteDeletedAt,
      localDeletedAt: other.localDeletedAt,
      messageTextUpdatedAt: other.messageTextUpdatedAt,
      user: other.user,
      pinned: other.pinned,
      pinnedAt: other.pinnedAt,
      pinExpires: other.pinExpires,
      pinnedBy: other.pinnedBy,
      poll: other.poll,
      pollId: other.pollId,
      custom: other.custom,
      state: other.state,
      i18n: other.i18n,
      restrictedVisibility: other.restrictedVisibility,
      moderation: other.moderation,
      draft: other.draft,
      reminder: other.reminder,
      channelRole: other.channelRole,
      sharedLocation: other.sharedLocation,
      deletedForMe: other.deletedForMe,
      cid: other.cid,
      html: other.html,
      mml: other.mml,
      deletedReplyCount: other.deletedReplyCount,
    );
  }

  /// Returns a new [Message] that is [other] reconciled with this message.
  ///
  /// `this` is the locally-known message and [other] is the incoming
  /// payload. Local-only timestamps ([localCreatedAt], [localUpdatedAt],
  /// [localDeletedAt]) are carried over from `this`. [poll],
  /// [sharedLocation], and the nested [quotedMessage] fall back to the
  /// local value when [other] omits them. The nested [quotedMessage] is
  /// reconciled recursively.
  ///
  /// If [other] is `null`, returns this message unchanged.
  Message updateWith(Message? other) {
    if (other == null) return this;

    // If we kept the local `deletedForMe` flag, the `type` and `state` on
    // [other] were derived without it, so we re-promote them here to keep
    // the message reading as deleted.
    final preservedDeletedForMe = other.deletedForMe ?? deletedForMe;
    final shouldPromoteDeletedForMe = preservedDeletedForMe == true && other.deletedForMe != true;

    return other.copyWith(
      // Local-only timestamps, so they are always taken from this instance.
      localCreatedAt: localCreatedAt,
      localUpdatedAt: localUpdatedAt,
      localDeletedAt: localDeletedAt,
      deletedForMe: preservedDeletedForMe,
      type: shouldPromoteDeletedForMe ? MessageType.deleted : null,
      state: shouldPromoteDeletedForMe ? MessageState.deletedForMe : null,
      // Preserve enrichment from this instance when [other] omits these
      // fields, as a partial payload may leave them out.
      poll: other.poll?.withTranslationsOf(poll) ?? poll,
      sharedLocation: other.sharedLocation ?? sharedLocation,
      ownReactions: other.ownReactions ?? ownReactions,
      markGroups: other.markGroups ?? markGroups,
      ownMarks: other.ownMarks ?? ownMarks,
      // A thread's draft is the current user's, which other users' updates of
      // the message do not carry; it goes only when the draft is deleted.
      draft: other.draft ?? draft,
      // Recursively merge so nested enrichment survives a stripped payload.
      quotedMessage: switch ((other.quotedMessage, quotedMessage)) {
        // Same target — merge to preserve local enrichment.
        (final incoming?, final local?) when incoming.id == local.id => local.updateWith(incoming),
        // Different target — trust the new payload.
        (final incoming?, _) => incoming,
        // The payload omitted the nested quote — keep the locally-known copy.
        (_, final local) => local,
      },
    );
  }

  /// Returns a new [Message] that is this message reconciled with the local
  /// changes from [other].
  ///
  /// The argument convention is the inverse of [updateWith]: here `this` is
  /// the incoming payload and [other] is the locally-known message.
  /// `serverResponse.syncWith(localMessage)` is equivalent to
  /// `localMessage.updateWith(serverResponse)`.
  ///
  /// See also:
  ///
  ///  * [updateWith], which performs the same reconciliation with the
  ///    arguments flipped.
  @Deprecated('Use updateWith instead — note the arguments are flipped')
  Message syncWith(Message? other) {
    if (other == null) return this;
    return other.updateWith(this);
  }

  @override
  List<Object?> get props => [
    id,
    text,
    type,
    attachments,
    mentionedChannel,
    mentionedGroupIds,
    mentionedGroups,
    mentionedHere,
    mentionedRoles,
    mentionedUsers,
    reactionGroups,
    latestReactions,
    ownReactions,
    markGroups,
    ownMarks,
    parentId,
    quotedMessage,
    quotedMessageId,
    replyCount,
    threadParticipants,
    showInChannel,
    shadowed,
    silent,
    command,
    localCreatedAt,
    remoteCreatedAt,
    localUpdatedAt,
    remoteUpdatedAt,
    localDeletedAt,
    remoteDeletedAt,
    messageTextUpdatedAt,
    user,
    pinned,
    pinnedAt,
    pinExpires,
    pinnedBy,
    poll,
    pollId,
    custom,
    state,
    i18n,
    restrictedVisibility,
    moderation,
    draft,
    reminder,
    channelRole,
    sharedLocation,
    deletedForMe,
    cid,
    html,
    mml,
    deletedReplyCount,
  ];
}

/// A filter for a message search.
///
/// See [MessageSearchFilterField] for the fields that can be filtered on.
///
/// ```dart
/// final filter = MessageSearchFilter.and([
///   MessageSearchFilter.autoComplete(MessageSearchFilterField.text, 'deploy'),
///   MessageSearchFilter.equal(MessageSearchFilterField.pinned, true),
/// ]);
/// ```
typedef MessageSearchFilter = Filter<Message>;

/// Represents a field that a message search can be filtered on.
class MessageSearchFilterField extends FilterField<Message> {
  /// Creates a message filter field named [remote] in queries, reading its
  /// value off an instance with [value].
  MessageSearchFilterField(super.remote, super.value);

  /// Creates a field the SDK does not model, read from [Message.custom].
  ///
  /// **Supported operators:** `$eq`, `$in`, `$gt`, `$gte`, `$lt`, `$lte`
  factory MessageSearchFilterField.custom(String remote) {
    return MessageSearchFilterField(remote, (it) => it.custom[remote]);
  }

  /// Filters messages by their id.
  ///
  /// **Supported operators:** `$eq`, `$in`, `$gt`, `$gte`, `$lt`, `$lte`,
  /// `$exists`
  static final id = MessageSearchFilterField(
    'id',
    (it) => it.id,
  );

  /// Filters messages by their text.
  ///
  /// **Supported operators:** `$eq`, `$in`, `$gt`, `$gte`, `$lt`, `$lte`,
  /// `$exists`, `$q`, `$autocomplete`
  static final text = MessageSearchFilterField(
    'text',
    (it) => it.text,
  );

  /// Filters messages by their type.
  ///
  /// **Supported operators:** `$eq`, `$in`, `$gt`, `$gte`, `$lt`, `$lte`,
  /// `$exists`
  static final type = MessageSearchFilterField(
    'type',
    (it) => it.type,
  );

  /// Filters messages by the id of the user who sent them.
  ///
  /// **Supported operators:** `$eq`, `$in`
  static final userId = MessageSearchFilterField(
    'user_id',
    (it) => it.user?.id,
  );

  /// Filters messages by the id of the message they reply to.
  ///
  /// **Supported operators:** `$eq`, `$in`, `$gt`, `$gte`, `$lt`, `$lte`,
  /// `$exists`
  static final parentId = MessageSearchFilterField(
    'parent_id',
    (it) => it.parentId,
  );

  /// Filters messages by how many replies they have.
  ///
  /// **Supported operators:** `$eq`, `$in`, `$gt`, `$gte`, `$lt`, `$lte`,
  /// `$exists`
  static final replyCount = MessageSearchFilterField(
    'reply_count',
    (it) => it.replyCount,
  );

  /// Filters messages by whether they are pinned.
  ///
  /// **Supported operators:** `$eq`
  static final pinned = MessageSearchFilterField(
    'pinned',
    (it) => it.pinned,
  );

  /// Filters messages by whether they carry an attachment.
  ///
  /// **Supported operators:** `$exists`
  static final attachments = MessageSearchFilterField(
    'attachments',
    (it) => it.attachments.takeIf((it) => it.isNotEmpty),
  );

  /// Filters messages by the type of any of their attachments.
  ///
  /// **Supported operators:** `$eq`, `$in`
  static final attachmentsType = MessageSearchFilterField(
    'attachments.type',
    (it) => it.attachments.map((it) => it.type),
  );

  /// Filters messages by the id of any of the users they mention.
  ///
  /// **Supported operators:** `$contains`
  static final mentionedUsersId = MessageSearchFilterField(
    'mentioned_users.id',
    (it) => it.mentionedUsers.map((it) => it.id),
  );

  /// Filters messages by their creation date.
  ///
  /// **Supported operators:** `$eq`, `$in`, `$gt`, `$gte`, `$lt`, `$lte`,
  /// `$exists`
  static final createdAt = MessageSearchFilterField(
    'created_at',
    (it) => it.createdAt,
  );

  /// Filters messages by their last update date.
  ///
  /// **Supported operators:** `$eq`, `$in`, `$gt`, `$gte`, `$lt`, `$lte`,
  /// `$exists`
  static final updatedAt = MessageSearchFilterField(
    'updated_at',
    (it) => it.updatedAt,
  );
}

/// Represents a sorting operation for a message search.
///
/// Searching is the only message query that takes a sort. It cannot be
/// combined with a non-zero pagination offset.
///
/// See [MessageSearchSortField] for the fields that can be sorted on.
///
/// ```dart
/// final sort = [MessageSearchSort.desc(MessageSearchSortField.relevance)];
/// ```
class MessageSearchSort extends Sort<Message> {
  /// Sorts by [field], smallest first.
  const MessageSearchSort.asc(
    MessageSearchSortField super.field, {
    super.nullOrdering,
  }) : super.asc();

  /// Sorts by [field], largest first.
  const MessageSearchSort.desc(
    MessageSearchSortField super.field, {
    super.nullOrdering,
  }) : super.desc();
}

/// Represents a field that message queries can be sorted on.
class MessageSearchSortField extends SortField<Message> {
  /// Creates a field named [remote] in queries, reading its value off an
  /// instance with `localValue`.
  ///
  /// For a name the SDK has not modelled; prefer the fields declared here.
  MessageSearchSortField(super.remote, super.localValue);

  /// Creates a field the SDK does not model, read from [Message.custom].
  ///
  /// Declared only where the API accepts a custom sort field.
  factory MessageSearchSortField.custom(String remote) {
    return MessageSearchSortField(remote, (it) => it.custom[remote]);
  }

  /// Sorts messages by their unique ID.
  static final id = MessageSearchSortField(
    'id',
    (it) => it.id,
  );

  /// Sorts messages by their creation date.
  ///
  /// This is the default sort field (in descending order).
  static final createdAt = MessageSearchSortField(
    'created_at',
    (it) => it.createdAt,
  );

  /// Sorts messages by their last update date.
  static final updatedAt = MessageSearchSortField(
    'updated_at',
    (it) => it.updatedAt,
  );

  /// Sorts messages by their text.
  static final text = MessageSearchSortField(
    'text',
    (it) => it.text,
  );

  /// Sorts messages by their type.
  static final type = MessageSearchSortField(
    'type',
    (it) => it.type,
  );

  /// Sorts messages by the id of the message they reply to.
  static final parentId = MessageSearchSortField(
    'parent_id',
    (it) => it.parentId,
  );

  /// Sorts messages by how many replies they have.
  static final replyCount = MessageSearchSortField(
    'reply_count',
    (it) => it.replyCount,
  );

  /// Sorts messages by whether they are pinned.
  ///
  /// Not honoured by every search: where it is not, the other terms decide the
  /// order and this one is ignored.
  static final pinned = MessageSearchSortField(
    'pinned',
    (it) => it.pinned,
  );

  /// Sorts search results by how well they match the query.
  ///
  /// Only meaningful for a search carrying a text filter; one without it drops
  /// this sort rather than failing. Not carried on a [Message], so a page
  /// re-sorted locally keeps the order it arrived in.
  static final relevance = MessageSearchSortField(
    'relevance',
    (_) => null,
  );
}

/// {@template messageType}
/// A type of the message that determines how the message is displayed and
/// handled by the system.
/// {@endtemplate}
extension type const MessageType(String _) implements String {
  /// A regular message created in the channel.
  static const regular = MessageType('regular');

  /// A temporary message which is only delivered to one user and not stored in
  /// the channel history.
  ///
  /// Ephemeral messages are normally used by commands (e.g. /giphy) to prompt
  /// messages or request for actions.
  static const ephemeral = MessageType('ephemeral');

  /// An error message generated as a result of a failed command.
  static const error = MessageType('error');

  /// The message is a reply to another message.
  static const reply = MessageType('reply');

  /// A message generated by a system event.
  static const system = MessageType('system');

  /// A deleted message.
  static const deleted = MessageType('deleted');

  /// Create a new instance from a json string.
  static MessageType fromJson(String type) => MessageType(type);

  /// Serialize to json string.
  static String? toJson(String type) {
    // We need to skip passing type if it's not regular or system as the API
    // does not expect it.
    if ([MessageType.regular, MessageType.system].contains(type)) {
      return type;
    }

    return null;
  }
}

/// Extension that adds message type functionality to Message objects.
///
/// This extension provides methods to determine the type of a message based on
/// the [Message.type] field.
extension MessageTypeHelper on Message {
  /// True if the message is a regular message.
  bool get isRegular => type == MessageType.regular;

  /// True if the message is ephemeral.
  bool get isEphemeral => type == MessageType.ephemeral;

  /// True if the message is a error.
  bool get isError => type == MessageType.error;

  /// True if the message is a reply to another message.
  bool get isReply => type == MessageType.reply;

  /// True if the message is a system info.
  bool get isSystem => type == MessageType.system;

  /// True if the message has been deleted.
  bool get isDeleted => type == MessageType.deleted;
}

/// Extension that adds visibility control functionality to Message objects.
///
/// This extension provides methods to determine if a message is visible to a
/// specific user based on the [Message.restrictedVisibility] list.
extension MessageVisibility on Message {
  /// Checks if this message has any visibility restrictions applied.
  ///
  /// Returns true if the restrictedVisibility list exists and contains at
  /// least one entry, indicating that visibility of this message is restricted
  /// to specific users.
  ///
  /// Returns false if the restrictedVisibility list is null or empty,
  /// indicating that this message is visible to all users.
  bool get hasRestrictedVisibility {
    final visibility = restrictedVisibility;
    if (visibility == null || visibility.isEmpty) return false;

    return true;
  }

  /// Determines if a message is visible to a specific user based on
  /// restricted visibility settings.
  ///
  /// Returns true in the following cases:
  /// - The restrictedVisibility list is null or empty (visible to everyone)
  /// - The provided userId is found in the restrictedVisibility list
  ///
  /// Returns false if the restrictedVisibility list exists and doesn't
  /// contain the provided userId.
  ///
  /// [userId] The unique identifier of the user to check visibility for.
  bool isVisibleTo(String userId) {
    final visibility = restrictedVisibility;
    if (visibility == null || visibility.isEmpty) return true;

    return visibility.contains(userId);
  }

  /// Determines if a message is not visible to a specific user based on
  /// restricted visibility settings.
  ///
  /// Returns true if the restrictedVisibility list exists and doesn't
  /// contain the provided userId.
  ///
  /// Returns false in the following cases:
  /// - The restrictedVisibility list is null or empty (visible to everyone)
  /// - The provided userId is found in the restrictedVisibility list
  ///
  /// [userId] The unique identifier of the user to check visibility for.
  bool isNotVisibleTo(String userId) => !isVisibleTo(userId);
}

/// Extension that adds moderation functionality to Message objects.
///
/// This extension provides methods to determine if a message is flagged,
/// bounced, removed, or shadowed by the moderation system.
extension MessageModerationHelper on Message {
  /// True if the message is flagged by the moderation system.
  bool get isFlagged => moderation?.action == ModerationAction.flag;

  /// True if the message is bounced by the moderation system.
  bool get isBounced => moderation?.action == ModerationAction.bounce;

  /// True if the message is removed by the moderation system.
  bool get isRemoved => moderation?.action == ModerationAction.remove;

  /// True if the message is shadowed by the moderation system.
  bool get isShadowed => moderation?.action == ModerationAction.shadow;

  /// True if the message is bounced with an error by the moderation system.
  bool get isBouncedWithError => isBounced && isError;
}

/// Mention helpers for [Message].
extension MessageMentionsX on Message {
  /// A copy of this message without the mentions missing from its text.
  ///
  /// A mention is kept while its `@` text is in the message: a user's id or
  /// name, a role, a group's name, `here` or `channel`.
  ///
  /// Fields that were never set stay untouched.
  Message removeMentionsIfNotIncluded() {
    final text = this.text;
    if (text == null) return this;

    // Whether [text] mentions [token] as a standalone @-prefixed word.
    //
    // Word-boundary lookarounds so that e.g. mentioning `@administrator`
    // doesn't satisfy a stale `admin` token, and `@channels` doesn't satisfy
    // `channel`.
    bool mentionsToken(String token) {
      final pattern = RegExp('(?<![A-Za-z0-9_])@${RegExp.escape(token)}(?![A-Za-z0-9_])');
      return pattern.hasMatch(text);
    }

    final updatedMentionedUsers = [...mentionedUsers];
    for (final user in mentionedUsers.toSet()) {
      if (mentionsToken(user.id)) continue;
      if (mentionsToken(user.nameOrId)) continue;

      updatedMentionedUsers.remove(user);
    }

    final updatedMentionedChannel = mentionedChannel == true ? mentionsToken('channel') : mentionedChannel;
    final updatedMentionedHere = mentionedHere == true ? mentionsToken('here') : mentionedHere;

    final updatedMentionedRoles = mentionedRoles?.where(mentionsToken).toList();
    final updatedMentionedGroups = mentionedGroups?.where((g) => mentionsToken(g.name)).toList();
    final updatedMentionedGroupIds = updatedMentionedGroups?.map((g) => g.id).toList() ?? mentionedGroupIds;

    return copyWith(
      mentionedUsers: updatedMentionedUsers,
      mentionedChannel: updatedMentionedChannel,
      mentionedHere: updatedMentionedHere,
      mentionedRoles: updatedMentionedRoles,
      mentionedGroups: updatedMentionedGroups,
      mentionedGroupIds: updatedMentionedGroupIds,
    );
  }
}

/// Extension that adds reaction manipulation functionality to Message objects.
///
/// This extension provides methods to add and delete reactions to/from messages,
/// with proper handling of reaction counts, scores, and timestamps.
extension MessageReactionHelper on Message {
  /// Adds a new reaction to the message.
  ///
  /// If [enforceUnique] is set to true, it will remove the existing current
  /// user's reaction before adding the new one.
  Message addMyReaction(
    Reaction reaction, {
    bool enforceUnique = false,
  }) {
    var updatedMessage = this;

    // If we are enforcing unique reactions, we need to delete the existing
    // reaction before adding the new one.
    if (enforceUnique) updatedMessage = updatedMessage.deleteMyReaction();

    final ownReactions = <Reaction>[...?updatedMessage.ownReactions];
    final latestReactions = <Reaction>[...?updatedMessage.latestReactions];
    final reactionGroups = <String, ReactionGroup>{
      ...?updatedMessage.reactionGroups,
    };

    // Add the new reaction to the own reactions and latest reactions.
    ownReactions.insert(0, reaction);
    latestReactions.insert(0, reaction);

    // Update the reaction groups.
    reactionGroups.update(
      reaction.type,
      (it) => it.copyWith(
        count: it.count + 1,
        sumScores: it.sumScores + reaction.score,
        firstReactionAt: [it.firstReactionAt, reaction.createdAt].minOrNull,
        lastReactionAt: [it.lastReactionAt, reaction.createdAt].maxOrNull,
      ),
      ifAbsent: () => ReactionGroup(
        count: 1,
        sumScores: reaction.score,
        firstReactionAt: reaction.createdAt,
        lastReactionAt: reaction.createdAt,
      ),
    );

    return updatedMessage.copyWith(
      ownReactions: ownReactions,
      latestReactions: latestReactions,
      reactionGroups: reactionGroups,
    );
  }

  /// Deletes all the current user's reactions from the message.
  ///
  /// Optionally, you can specify a [reactionType] to delete only that specific
  /// current user's reaction.
  Message deleteMyReaction({
    String? reactionType,
  }) {
    final reactionsToDelete = this.ownReactions?.where((it) {
      if (reactionType != null) return it.type == reactionType;
      return true;
    });

    // If there are no reactions to delete, we can return the message as is.
    if (reactionsToDelete == null || reactionsToDelete.isEmpty) return this;

    final ownReactions = <Reaction>[...?this.ownReactions];
    final latestReactions = <Reaction>[...?this.latestReactions];
    final reactionGroups = <String, ReactionGroup>{...?this.reactionGroups};

    for (final reaction in reactionsToDelete) {
      final type = reaction.type;

      bool match(Reaction r) => r.type == type && r.userId == reaction.userId;

      // Remove from own reactions and latest reactions.
      ownReactions.removeWhere(match);
      latestReactions.removeWhere(match);

      final group = reactionGroups.remove(type);
      if (group == null) continue;

      // Keep the group while count is positive; score may be zero or negative.
      final updatedCount = group.count - 1;
      final updatedSumScores = group.sumScores - reaction.score;

      if (updatedCount > 0) {
        reactionGroups[type] = group.copyWith(
          count: updatedCount,
          sumScores: updatedSumScores,
        );
      }
    }

    return copyWith(
      ownReactions: ownReactions,
      latestReactions: latestReactions,
      reactionGroups: reactionGroups,
    );
  }
}

/// Local updates of the marks on a [Message].
///
/// Each user is counted once per mark type.
extension MessageMarkHelper on Message {
  static const _latestByLimit = 100;

  /// Adds the [mark] another user put on this message to [markGroups].
  ///
  /// A user already listed for the mark's type is not counted again. Returns
  /// a new message, and does not contact the server.
  Message addMark(MessageMark mark) {
    final group = markGroups?[mark.type] ?? const MarkGroup();
    if (group.latestBy.any((it) => it.userId == mark.userId)) return this;

    final marker = MessageMarker(
      userId: mark.userId,
      createdAt: mark.createdAt,
    );
    final latestBy = [marker, ...group.latestBy].take(_latestByLimit);
    final updatedGroup = group.copyWith(
      count: group.count + 1,
      latestBy: latestBy.toList(),
    );

    return copyWith(
      markGroups: {...?markGroups, mark.type: updatedGroup},
    );
  }

  /// Adds the [mark] the current user put on this message to [ownMarks].
  ///
  /// A mark of a type the current user already has is ignored. Returns a new
  /// message, and does not contact the server.
  Message addMyMark(MessageMark mark) {
    final ownMarks = this.ownMarks ?? const [];
    if (ownMarks.any((it) => it.type == mark.type)) return this;

    final ownMark = OwnMark(type: mark.type, createdAt: mark.createdAt);
    return copyWith(ownMarks: [...ownMarks, ownMark]);
  }
}
