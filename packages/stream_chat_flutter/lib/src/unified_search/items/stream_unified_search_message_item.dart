import 'package:flutter/material.dart';

import '../../../stream_chat_flutter.dart';
import '../view/unified_search_channel_avatar.dart';
import '../view/unified_search_highlighted_text.dart';

/// A row for a message that matched a unified search.
///
/// Draws a [DefaultStreamUnifiedSearchMessageItem], unless a builder for
/// [StreamUnifiedSearchMessageItemProps] is registered with
/// [streamChatComponentBuilders].
///
/// See also:
///
///  * [StreamUnifiedSearchMessageItemProps], the data the row draws.
///  * [DefaultStreamUnifiedSearchMessageItem], the row drawn by default.
///  * [StreamUnifiedSearchView], which shows it.
class StreamUnifiedSearchMessageItem extends StatelessWidget {
  /// Creates a row for [message], sent in [channel].
  StreamUnifiedSearchMessageItem({
    super.key,
    required Message message,
    required String query,
    ChannelModel? channel,
    VoidCallback? onTap,
  }) : props = .new(message: message, channel: channel, query: query, onTap: onTap);

  /// Creates a row from pre-built [props].
  const StreamUnifiedSearchMessageItem.fromProps({super.key, required this.props});

  /// The properties of the row.
  final StreamUnifiedSearchMessageItemProps props;

  @override
  Widget build(BuildContext context) {
    final builder = context.chatComponentBuilder<StreamUnifiedSearchMessageItemProps>();
    return builder?.call(context, props) ?? DefaultStreamUnifiedSearchMessageItem(props: props);
  }
}

/// The properties of a [StreamUnifiedSearchMessageItem].
@immutable
final class StreamUnifiedSearchMessageItemProps {
  /// Creates the properties of a message row.
  const StreamUnifiedSearchMessageItemProps({
    required this.message,
    required this.query,
    this.channel,
    this.onTap,
  });

  /// The message that matched.
  final Message message;

  /// The channel [message] was sent in.
  ///
  /// Null when the result came without it. Comes with up to four of its
  /// members when the search asks for them.
  final ChannelModel? channel;

  /// The searched text, whose words the default row highlights.
  final String query;

  /// Called when the row is tapped, or null when it cannot be picked.
  final VoidCallback? onTap;

  /// Creates a copy with the given fields replaced.
  StreamUnifiedSearchMessageItemProps copyWith({
    Message? message,
    ChannelModel? channel,
    String? query,
    VoidCallback? onTap,
  }) {
    return StreamUnifiedSearchMessageItemProps(
      message: message ?? this.message,
      channel: channel ?? this.channel,
      query: query ?? this.query,
      onTap: onTap ?? this.onTap,
    );
  }
}

/// The default row for a message that matched a unified search.
///
/// Shows who sent it, the group channel it was sent in, when, and its text.
/// Words that match [StreamUnifiedSearchMessageItemProps.query] are
/// highlighted. A system message shows its channel in place of a sender.
class DefaultStreamUnifiedSearchMessageItem extends StatelessWidget {
  /// Creates the default row for [props].
  const DefaultStreamUnifiedSearchMessageItem({super.key, required this.props});

  /// The properties of the row.
  final StreamUnifiedSearchMessageItemProps props;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.streamColorScheme;
    final translations = context.translations;
    final currentUserId = StreamChat.of(context).currentUser?.id;

    final message = props.message;
    final channel = props.channel;
    final members = channel?.members ?? const <Member>[];
    final isSystem = message.type == .system;
    final sender = message.user;
    final enabled = props.onTap != null;

    final channelName = channel.displayName(members: members, currentUserId: currentUserId);
    final senderName = switch (sender) {
      final sender? when sender.id == currentUserId => translations.youText,
      final sender? => sender.name,
      null => '',
    };

    final title = switch (isSystem) {
      true => TextSpan(text: channelName),
      false => TextSpan(
        text: senderName,
        children: [
          if (!channel.isDirectConversation && channelName.isNotEmpty && channelName != senderName)
            TextSpan(
              text: ' · $channelName',
              style: TextStyle(color: enabled ? colorScheme.textSecondary : null, fontWeight: .normal),
            ),
        ],
      ),
    };

    final titleStyle = StreamChannelListItemTheme.of(context).titleStyle;
    final titleColor = titleStyle?.color ?? colorScheme.textPrimary;

    final leading = switch ((isSystem, sender)) {
      (false, final sender?) => StreamUserAvatar(user: sender, size: .xl, showOnlineIndicator: false),
      _ => UnifiedSearchChannelAvatar(channel: channel, members: members),
    };

    return StreamChannelListTile(
      avatar: leading,
      title: UnifiedSearchHighlightedText.rich(
        title,
        query: props.query,
        matchStyle: enabled ? TextStyle(color: titleColor) : null,
      ),
      subtitle: UnifiedSearchHighlightedText(
        message.text ?? '',
        query: props.query,
        matchStyle: TextStyle(color: enabled ? colorScheme.textPrimary : null, fontWeight: .w600),
      ),
      timestamp: StreamTimestamp(date: message.createdAt.toLocal()),
      onTap: props.onTap,
      enabled: enabled,
    );
  }
}
