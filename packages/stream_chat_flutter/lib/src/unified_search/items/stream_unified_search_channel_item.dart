import 'package:flutter/material.dart';

import '../../../stream_chat_flutter.dart';
import '../view/unified_search_channel_avatar.dart';
import '../view/unified_search_highlighted_text.dart';

/// A row for a channel that matched a unified search.
///
/// Draws a [DefaultStreamUnifiedSearchChannelItem], unless a builder for
/// [StreamUnifiedSearchChannelItemProps] is registered with
/// [streamChatComponentBuilders].
///
/// See also:
///
///  * [StreamUnifiedSearchChannelItemProps], the data the row draws.
///  * [DefaultStreamUnifiedSearchChannelItem], the row drawn by default.
///  * [StreamUnifiedSearchView], which shows it.
class StreamUnifiedSearchChannelItem extends StatelessWidget {
  /// Creates a row for [channelState].
  StreamUnifiedSearchChannelItem({
    super.key,
    required ChannelState channelState,
    required String query,
    VoidCallback? onTap,
  }) : props = .new(channelState: channelState, query: query, onTap: onTap);

  /// Creates a row from pre-built [props].
  const StreamUnifiedSearchChannelItem.fromProps({super.key, required this.props});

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

  /// The channel that matched, with up to four of its members.
  final ChannelState channelState;

  /// The searched text, whose words the default row highlights.
  final String query;

  /// Called when the row is tapped, or null when it cannot be picked.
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
  const DefaultStreamUnifiedSearchChannelItem({super.key, required this.props});

  /// The properties of the row.
  final StreamUnifiedSearchChannelItemProps props;

  @override
  Widget build(BuildContext context) {
    final translations = context.translations;
    final currentUserId = StreamChat.of(context).currentUser?.id;
    final channel = props.channelState.channel;
    final members = props.channelState.members ?? channel?.members ?? const [];

    final subtitle = switch (channel.isDirectConversation) {
      true => translations.directMessageLabel,
      false => translations.membersCountText(channel?.memberCount ?? members.length),
    };

    return StreamChannelListTile(
      avatar: UnifiedSearchChannelAvatar(channel: channel, members: members),
      title: UnifiedSearchHighlightedText(
        channel.displayName(members: members, currentUserId: currentUserId),
        query: props.query,
      ),
      subtitle: Text(subtitle),
      onTap: props.onTap,
      enabled: props.onTap != null,
    );
  }
}
