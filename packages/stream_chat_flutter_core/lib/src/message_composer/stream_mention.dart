import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_chat/stream_chat.dart';

part 'stream_mention.freezed.dart';

/// A user, role, group or everyone, mentioned in a message.
///
/// The composer sends the mentions it holds with the message, dropping any
/// whose `@` text was deleted. The message list builds them from a message to
/// show and tap its mentions.
///
/// An app may add its own kinds, so a `switch` over one needs a default case.
///
/// See also:
///
///  * `StreamMentionAutocompleteSource`, which offers mentions while typing.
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

  /// The user notified, whose name is the mention's text.
  @override
  final User user;

  @override
  String get display => user.name;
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
/// A message names the role without its details; `client.searchRoles` finds
/// them.
@freezed
final class StreamRoleMention extends StreamMention with _$StreamRoleMention {
  /// Creates a mention of the role named [role].
  const StreamRoleMention({required this.role});

  /// The name of the role, which is also the mention's text.
  @override
  final String role;

  @override
  String get display => role;
}

/// A mention of a user group, notifying the users in it.
@freezed
final class StreamGroupMention extends StreamMention with _$StreamGroupMention {
  /// Creates a mention of [userGroup].
  const StreamGroupMention({required this.userGroup});

  /// The group notified, whose name is the mention's text.
  @override
  final UserGroup userGroup;

  @override
  String get display => userGroup.name;
}
