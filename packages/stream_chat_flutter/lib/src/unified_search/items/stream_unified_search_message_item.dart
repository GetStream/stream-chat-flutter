import 'package:flutter/material.dart';

import '../../../stream_chat_flutter.dart';
import '../view/unified_search_highlighted_text.dart';

/// A row for a message that matched a unified search.
///
/// Draws a [DefaultStreamUnifiedSearchMessageItem], unless a builder for
/// [StreamUnifiedSearchMessageItemProps] is registered with
/// [streamChatComponentBuilders].
///
/// ```dart
/// StreamUnifiedSearchMessageItem(
///   message: message,
///   channel: channel,
///   query: 'mateo',
///   onTap: () => openMessage(message),
/// )
/// ```
///
/// See also:
///
///  * [StreamUnifiedSearchMessageItemProps], which holds the data it draws.
///  * [DefaultStreamUnifiedSearchMessageItem], which is drawn by default.
///  * [StreamUnifiedSearchView], which shows this row.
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
  const StreamUnifiedSearchMessageItem.fromProps({
    super.key,
    required this.props,
  });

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

  /// The channel [message] was sent in, or null if it is unknown.
  ///
  /// Its members are included when
  /// [StreamUnifiedSearchOptions.messagesIncludeMembers] is true.
  final ChannelModel? channel;

  /// The searched text, whose words the default row highlights.
  final String query;

  /// Called when the row is tapped, or null when it is disabled.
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
/// Shows who sent it, when, its text, and the channel it was sent in unless
/// that is a one-to-one conversation. Words that match
/// [StreamUnifiedSearchMessageItemProps.query] are highlighted.
///
/// A system message, or one without a sender, shows the image of its channel
/// in place of the sender's avatar.
class DefaultStreamUnifiedSearchMessageItem extends StatelessWidget {
  /// Creates the default row for [props].
  const DefaultStreamUnifiedSearchMessageItem({
    super.key,
    required this.props,
  });

  /// The properties of the row.
  final StreamUnifiedSearchMessageItemProps props;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.streamColorScheme;
    final translations = context.translations;
    final currentUser = StreamChat.of(context).currentUser;

    final message = props.message;
    final channel = props.channel;
    final members = channel?.members ?? const <Member>[];
    final enabled = props.onTap != null;

    // Only some members are loaded, so a "+ N" would be the wrong count.
    final channelName = channel?.formatName(currentUser: currentUser, maxMembers: members.length);

    final avatar = switch (message.user) {
      final user? when !message.isSystem => StreamUserAvatar(user: user, size: .xl),
      _ => StreamAvatar(
        imageUrl: channel?.image,
        size: .xl,
        placeholder: (context) => Icon(context.streamIcons.users),
      ),
    };

    final name = switch (message.user) {
      final user? when user.id == currentUser?.id => translations.youText,
      final user => user?.name ?? '',
    };

    final isOneToOne = channel?.isOneToOne ?? false;
    final showsChannelSuffix = !isOneToOne && channelName != null;
    final title = TextSpan(
      text: name,
      children: [
        if (showsChannelSuffix)
          TextSpan(
            text: ' · $channelName',
            style: TextStyle(color: enabled ? colorScheme.textSecondary : null, fontWeight: .normal),
          ),
      ],
    );

    return _MessageTile(
      avatar: avatar,
      title: UnifiedSearchHighlightedText.rich(
        title,
        query: props.query,
        enabled: enabled,
      ),
      subtitle: UnifiedSearchHighlightedText(
        message.text ?? '',
        query: props.query,
        enabled: enabled,
        matchStyle: const TextStyle(fontWeight: .w600),
      ),
      timestamp: StreamTimestamp(date: message.createdAt.toLocal()),
      onTap: props.onTap,
    );
  }
}

// The layout of a message row, with its text dimmed when it can't be tapped.
class _MessageTile extends StatelessWidget {
  const _MessageTile({
    required this.avatar,
    required this.title,
    required this.subtitle,
    required this.timestamp,
    required this.onTap,
  });

  final Widget avatar;
  final Widget title;
  final Widget subtitle;
  final Widget timestamp;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;
    final textTheme = context.streamTextTheme;
    final colorScheme = context.streamColorScheme;

    final enabled = onTap != null;
    final disabledColor = enabled ? null : colorScheme.textDisabled;
    final titleStyle = textTheme.headingSm.copyWith(color: disabledColor ?? colorScheme.textPrimary);
    final subtitleStyle = textTheme.captionDefault.copyWith(color: disabledColor ?? colorScheme.textSecondary);
    final timestampStyle = textTheme.captionDefault.copyWith(color: disabledColor ?? colorScheme.textTertiary);

    final titleRow = Row(
      spacing: spacing.md,
      children: [
        Expanded(
          child: DefaultTextStyle.merge(style: titleStyle, child: title),
        ),
        DefaultTextStyle.merge(style: timestampStyle, child: timestamp),
      ],
    );

    return MergeSemantics(
      child: Padding(
        padding: .all(spacing.xxs),
        child: StreamListTileContainer(
          enabled: enabled,
          onTap: onTap,
          contentPadding: .all(spacing.sm),
          child: Row(
            spacing: spacing.md,
            children: [
              avatar,
              Expanded(
                child: Column(
                  mainAxisSize: .min,
                  spacing: spacing.xxs,
                  crossAxisAlignment: .start,
                  children: [
                    titleRow,
                    DefaultTextStyle.merge(style: subtitleStyle, child: subtitle),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
