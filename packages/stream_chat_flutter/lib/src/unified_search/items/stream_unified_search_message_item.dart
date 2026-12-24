import 'package:flutter/material.dart';

import '../../../stream_chat_flutter.dart';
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
/// highlighted.
///
/// A system message, or one without a sender, shows its channel in place of
/// the sender. A system message without a channel shows its sender.
class DefaultStreamUnifiedSearchMessageItem extends StatelessWidget {
  /// Creates the default row for [props].
  const DefaultStreamUnifiedSearchMessageItem({super.key, required this.props});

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

    // `formatName` names a channel without members after the current user, and
    // its "+ N" would count only the members that were loaded.
    final channelName = members.isEmpty
        ? channel?.name
        : channel?.formatName(currentUser: currentUser, maxMembers: members.length);

    // A system message is about its channel, so the row shows the channel even
    // when the message has a sender.
    final showsChannel = message.isSystem && channel != null;
    final sender = showsChannel ? null : message.user;

    final avatar = switch (sender) {
      final sender? => StreamUserAvatar(user: sender, size: .xl),
      null => StreamAvatar(
        imageUrl: channel?.image,
        size: .xl,
        placeholder: (context) => Icon(context.streamIcons.users),
      ),
    };

    final name = switch (sender) {
      final sender? when sender.id == currentUser?.id => translations.youText,
      final sender? => sender.name,
      null => channelName ?? translations.noTitleText,
    };

    final showsChannelSuffix = channel != null && !channel.isOneToOne && channelName != null && channelName != name;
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

// Lays out a message row, with its text dimmed when it can't be tapped.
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
