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
///   query: 'mateo',
///   channel: channel,
///   onTap: () => openChannel(channel),
/// )
/// ```
///
/// See also:
///
///  * [StreamUnifiedSearchChannelItemProps], which holds the data it draws.
///  * [DefaultStreamUnifiedSearchChannelItem], which is drawn by default.
///  * [StreamUnifiedSearchView], which shows this row.
class StreamUnifiedSearchChannelItem extends StatelessWidget {
  /// Creates a row for [channel].
  StreamUnifiedSearchChannelItem({
    super.key,
    required String query,
    required ChannelState channel,
    VoidCallback? onTap,
  }) : props = .new(query: query, channel: channel, onTap: onTap);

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
    if (builder != null) return builder(context, props);
    return DefaultStreamUnifiedSearchChannelItem(props: props);
  }
}

/// The properties of a [StreamUnifiedSearchChannelItem].
@immutable
final class StreamUnifiedSearchChannelItemProps {
  /// Creates the properties of a channel row.
  const StreamUnifiedSearchChannelItemProps({
    required this.query,
    required this.channel,
    this.onTap,
  });

  /// The searched text, whose words the default row highlights.
  final String query;

  /// The channel that matched, with some or all of its members.
  final ChannelState channel;

  /// Called when the row is tapped.
  ///
  /// If null, the row is disabled.
  final VoidCallback? onTap;

  /// Creates a copy with the given fields replaced.
  StreamUnifiedSearchChannelItemProps copyWith({
    String? query,
    ChannelState? channel,
    VoidCallback? onTap,
  }) {
    return StreamUnifiedSearchChannelItemProps(
      query: query ?? this.query,
      channel: channel ?? this.channel,
      onTap: onTap ?? this.onTap,
    );
  }
}

/// The default row for a channel that matched a unified search.
///
/// Shows the channel's avatar and name, and whether it is a direct message or
/// how many members it has. The parts of the name that match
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
    final channel = props.channel;
    final enabled = props.onTap != null;

    return StreamChannelListTile(
      avatar: _ChannelAvatar(channel: channel),
      title: _ChannelTitle(query: props.query, channel: channel, enabled: enabled),
      subtitle: _ChannelSubtitle(channel: channel),
      enabled: enabled,
      onTap: props.onTap,
    );
  }
}

// The image of a channel, the other member of a direct conversation, or the
// members of a group.
class _ChannelAvatar extends StatelessWidget {
  const _ChannelAvatar({required this.channel});

  final ChannelState channel;

  @override
  Widget build(BuildContext context) {
    final channelModel = channel.channel;
    final members = channel.members ?? const [];
    final isGroup = channelModel?.isGroup ?? false;
    final groupLabel = isGroup ? context.translations.accessibility.channelGroupLabel : null;

    if (channelModel?.image case final imageUrl?) {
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

    if (channelModel != null && channelModel.isOneToOne && otherUser != null) {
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

// The name of a channel, or of its members when it has none.
class _ChannelTitle extends StatelessWidget {
  const _ChannelTitle({
    required this.query,
    required this.channel,
    required this.enabled,
  });

  final String query;
  final ChannelState channel;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final currentUser = StreamChat.of(context).currentUser;
    final channelModel = channel.channel?.copyWith(members: channel.members);

    // Only some members are loaded, so a "+ N" would be the wrong count.
    final channelName = channelModel?.formatName(
      currentUser: currentUser,
      maxMembers: channel.members?.length ?? 0,
    );

    return UnifiedSearchHighlightedText(
      channelName ?? context.translations.noTitleText,
      query: query,
      enabled: enabled,
    );
  }
}

// Whether a channel is a direct message, or how many members it has.
class _ChannelSubtitle extends StatelessWidget {
  const _ChannelSubtitle({required this.channel});

  final ChannelState channel;

  @override
  Widget build(BuildContext context) {
    final translations = context.translations;
    final channelModel = channel.channel;

    final isOneToOne = channelModel?.isOneToOne ?? false;
    if (isOneToOne) return Text(translations.directMessageLabel);

    final memberCount = channelModel?.memberCount ?? channel.members?.length ?? 0;
    return Text(translations.membersCountText(memberCount));
  }
}
