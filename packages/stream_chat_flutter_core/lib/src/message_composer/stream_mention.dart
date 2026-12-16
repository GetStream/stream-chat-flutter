/// @docImport 'autocomplete/triggers/stream_mention_trigger.dart';
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_chat/stream_chat.dart';

part 'stream_mention.freezed.dart';

/// A user, role, group or everyone, mentioned in a message.
///
/// Only the built-in kinds are sent with the message. Custom kinds are
/// compared with `==`, so they should override it.
///
/// See also:
///
///  * [StreamMentionTrigger], which offers mentions while typing.
abstract base class StreamMention {
  /// Creates a mention.
  const StreamMention();

  /// The text that stands for this mention in the message, without the `@`.
  String get display;
}

/// A mention of a single user, notifying that user.
@freezed
final class StreamUserMention extends StreamMention with _$StreamUserMention {
  /// Creates a mention of [user].
  const StreamUserMention({required this.user});

  /// The user to notify, whose name or id is the mention's text.
  final User user;

  @override
  String get display => user.nameOrId;
}

/// A mention of everyone in the channel, written `@channel`.
@freezed
final class StreamChannelMention extends StreamMention with _$StreamChannelMention {
  /// Creates an `@channel` mention.
  const StreamChannelMention();

  @override
  String get display => 'channel';
}

/// A mention of everyone in the channel who is online, written `@here`.
@freezed
final class StreamHereMention extends StreamMention with _$StreamHereMention {
  /// Creates an `@here` mention.
  const StreamHereMention();

  @override
  String get display => 'here';
}

/// A mention of a role, notifying the channel members who have it.
///
/// A message names the role without its details; to find them, consider
/// [StreamChatClient.searchRoles].
@freezed
final class StreamRoleMention extends StreamMention with _$StreamRoleMention {
  /// Creates a mention of the role named [role].
  const StreamRoleMention({required this.role});

  /// The name of the role, which is also the mention's text.
  final String role;

  @override
  String get display => role;
}

/// A mention of a user group, notifying the users in it.
@freezed
final class StreamGroupMention extends StreamMention with _$StreamGroupMention {
  /// Creates a mention of [userGroup].
  const StreamGroupMention({required this.userGroup});

  /// The group to notify, whose name is the mention's text.
  final UserGroup userGroup;

  @override
  String get display => userGroup.name;
}
