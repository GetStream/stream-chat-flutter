import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

import '../../../stream_chat_flutter.dart';
import '../view/unified_search_highlighted_text.dart';

/// A row for a channel that matched a unified search.
///
/// Draws a [DefaultStreamUnifiedSearchChannelItem], unless a builder for
/// [StreamUnifiedSearchChannelItemProps] is registered with
/// [streamChatComponentBuilders].
///
/// ```dart
/// StreamUnifiedSearchChannelItem(
///   channelState: channelState,
///   query: 'mateo',
///   onTap: () => openChannel(channelState),
/// )
/// ```
///
/// See also:
///
///  * [StreamUnifiedSearchChannelItemProps], which holds the data it draws.
///  * [DefaultStreamUnifiedSearchChannelItem], which is drawn by default.
///  * [StreamUnifiedSearchView], which shows this row.
class StreamUnifiedSearchChannelItem extends StatelessWidget {
  /// Creates a row for [channelState].
  StreamUnifiedSearchChannelItem({
    super.key,
    required ChannelState channelState,
    required String query,
    VoidCallback? onTap,
  }) : props = .new(channelState: channelState, query: query, onTap: onTap);

  /// Creates a row from pre-built [props].
  const StreamUnifiedSearchChannelItem.fromProps({
    super.key,
    required this.props,
  });

  /// The properties of the row.
  final StreamUnifiedSearchChannelItemProps props;

  @override
  Widget build(BuildContext context) {
    final builder = context.chatComponentBuilder<StreamUnifiedSearchChannelItemProps>();
    return builder?.call(context, props) ?? DefaultStreamUnifiedSearchChannelItem(props: props);
  }
}

/// The properties of a [StreamUnifiedSearchChannelItem].
@immutable
final class StreamUnifiedSearchChannelItemProps {
  /// Creates the properties of a channel row.
  const StreamUnifiedSearchChannelItemProps({
    required this.channelState,
    required this.query,
    this.onTap,
  });

  /// The channel that matched, with some or all of its members.
  final ChannelState channelState;

  /// The searched text, whose words the default row highlights.
  final String query;

  /// Called when the row is tapped, or null when it is disabled.
  final VoidCallback? onTap;

  /// Creates a copy with the given fields replaced.
  StreamUnifiedSearchChannelItemProps copyWith({
    ChannelState? channelState,
    String? query,
    VoidCallback? onTap,
  }) {
    return StreamUnifiedSearchChannelItemProps(
      channelState: channelState ?? this.channelState,
      query: query ?? this.query,
      onTap: onTap ?? this.onTap,
    );
  }
}

/// The default row for a channel that matched a unified search.
///
/// Shows the channel's avatar and name, and whether it is a direct message or
/// how many members it has. Words of the name that match
/// [StreamUnifiedSearchChannelItemProps.query] are highlighted.
class DefaultStreamUnifiedSearchChannelItem extends StatelessWidget {
  /// Creates the default row for [props].
  const DefaultStreamUnifiedSearchChannelItem({
    super.key,
    required this.props,
  });

  /// The properties of the row.
  final StreamUnifiedSearchChannelItemProps props;

  @override
  Widget build(BuildContext context) {
    final translations = context.translations;
    final currentUser = StreamChat.of(context).currentUser;
    final channel = props.channelState.channel;
    final members = props.channelState.members ?? const [];

    // Only some members are loaded, so a "+ N" would be the wrong count.
    final name = channel
        ?.copyWith(members: props.channelState.members)
        .formatName(currentUser: currentUser, maxMembers: members.length);

    final subtitle = switch (channel?.isOneToOne ?? false) {
      true => translations.directMessageLabel,
      false => translations.membersCountText(channel?.memberCount ?? members.length),
    };

    final enabled = props.onTap != null;

    return StreamChannelListTile(
      avatar: _ChannelAvatar(channelState: props.channelState),
      title: UnifiedSearchHighlightedText(
        name ?? translations.noTitleText,
        query: props.query,
        enabled: enabled,
      ),
      subtitle: Text(subtitle),
      onTap: props.onTap,
      enabled: enabled,
    );
  }
}

// The image of a channel, the other member of a direct conversation, or the
// members of a group.
class _ChannelAvatar extends StatelessWidget {
  const _ChannelAvatar({required this.channelState});

  final ChannelState channelState;

  @override
  Widget build(BuildContext context) {
    final channel = channelState.channel;
    final members = channelState.members ?? const [];
    final isGroup = channel?.isGroup ?? false;
    final groupLabel = isGroup ? context.translations.accessibility.channelGroupLabel : null;

    if (channel?.image case final imageUrl?) {
      return StreamAvatar(
        imageUrl: imageUrl,
        size: .xl,
        semanticsLabel: groupLabel,
        placeholder: (context) => Icon(context.streamIcons.users),
      );
    }

    final currentUserId = StreamChat.of(context).currentUser?.id;
    final users = [for (final member in members) ?member.user];
    final otherUser = users.firstWhereOrNull((it) => it.id != currentUserId) ?? users.firstOrNull;

    if (channel != null && channel.isOneToOne && otherUser != null) {
      return StreamUserAvatar(
        user: otherUser,
        size: .xl,
        showOnlineIndicator: otherUser.online,
      );
    }

    return StreamUserAvatarGroup(
      users: users.sortedBy<num>((it) => it.id == currentUserId ? 1 : 0),
      size: .xl,
      semanticsLabel: groupLabel,
    );
  }
}
