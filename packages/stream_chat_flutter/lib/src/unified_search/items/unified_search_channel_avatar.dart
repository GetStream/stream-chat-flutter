import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import '../../../stream_chat_flutter.dart';

/// The avatar of a channel in a unified search result.
///
/// Uses the channel's image, or the other member of a direct conversation,
/// or the first members of a group.
@internal
class UnifiedSearchChannelAvatar extends StatelessWidget {
  /// Creates the avatar of [channel].
  const UnifiedSearchChannelAvatar({
    super.key,
    required this.channel,
    required this.members,
  });

  /// The channel, or null when the result came without it.
  final ChannelModel? channel;

  /// The members that came with the channel.
  final List<Member> members;

  @override
  Widget build(BuildContext context) {
    final image = channel?.extraData['image'].safeCast<String>();
    if (image != null && image.isNotEmpty) {
      return StreamAvatar(
        size: .xl,
        imageUrl: image,
        placeholder: (context) => Icon(context.streamIcons.users),
      );
    }

    final currentUserId = StreamChat.of(context).currentUser?.id;
    final users = [for (final member in members) ?member.user];

    if (channel.isDirectConversation) {
      final other = users.firstWhereOrNull((it) => it.id != currentUserId) ?? users.firstOrNull;
      if (other != null) return StreamUserAvatar(size: .xl, user: other, showOnlineIndicator: false);
    }

    return StreamUserAvatarGroup(
      size: .xl,
      users: users.sortedBy<num>((it) => it.id == currentUserId ? 1 : 0),
    );
  }
}

/// How a unified search result describes its channel.
@internal
extension UnifiedSearchChannelExtension on ChannelModel? {
  /// Whether this is a direct conversation between two users.
  bool get isDirectConversation {
    final channel = this;
    if (channel == null) return false;
    return channel.id.startsWith('!members') && channel.memberCount == 2;
  }

  /// The name of this channel as a search result shows it.
  ///
  /// Uses the channel's name, or the names of its [members] other than
  /// [currentUserId] when it has none, or its ID when it has neither. Empty
  /// when there is no channel and no other member to name.
  String displayName({required List<Member> members, String? currentUserId}) {
    if (this?.name case final name? when name.isNotEmpty) return name;

    final others = [
      for (final member in members)
        if (member.user case final user? when user.id != currentUserId) user.name,
    ];
    if (others.isNotEmpty) return others.join(', ');

    return this?.id ?? '';
  }
}
