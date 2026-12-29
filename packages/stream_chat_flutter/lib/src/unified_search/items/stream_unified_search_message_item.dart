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
///   query: 'mateo',
///   message: message,
///   channel: channel,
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
    required String query,
    required Message message,
    ChannelModel? channel,
    List<String> matchedTerms = const [],
    VoidCallback? onTap,
  }) : props = .new(
         query: query,
         message: message,
         channel: channel,
         matchedTerms: matchedTerms,
         onTap: onTap,
       );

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
    if (builder != null) return builder(context, props);
    return DefaultStreamUnifiedSearchMessageItem(props: props);
  }
}

/// The properties of a [StreamUnifiedSearchMessageItem].
@immutable
final class StreamUnifiedSearchMessageItemProps {
  /// Creates the properties of a message row.
  const StreamUnifiedSearchMessageItemProps({
    required this.query,
    required this.message,
    this.channel,
    this.matchedTerms = const [],
    this.onTap,
  });

  /// The searched text.
  final String query;

  /// The message that matched.
  final Message message;

  /// The channel [message] was sent in, or null if it is unknown.
  ///
  /// Its members are included when
  /// [StreamUnifiedSearchOptions.messagesIncludeMembers] is true.
  final ChannelModel? channel;

  /// The words of the message text that matched, in lowercase.
  ///
  /// The default row highlights these in the text. If empty, it highlights the
  /// words of [query] instead.
  final List<String> matchedTerms;

  /// Called when the row is tapped.
  ///
  /// If null, the row is disabled.
  final VoidCallback? onTap;

  /// Creates a copy with the given fields replaced.
  StreamUnifiedSearchMessageItemProps copyWith({
    String? query,
    Message? message,
    ChannelModel? channel,
    List<String>? matchedTerms,
    VoidCallback? onTap,
  }) {
    return StreamUnifiedSearchMessageItemProps(
      query: query ?? this.query,
      message: message ?? this.message,
      channel: channel ?? this.channel,
      matchedTerms: matchedTerms ?? this.matchedTerms,
      onTap: onTap ?? this.onTap,
    );
  }
}

/// The default row for a message that matched a unified search.
///
/// Shows who sent it, when, its text, and the channel it was sent in unless
/// that is a one-to-one conversation. A long text is cut so that its first
/// match shows.
///
/// Highlights the words of [StreamUnifiedSearchMessageItemProps.query] in the
/// names, and [StreamUnifiedSearchMessageItemProps.matchedTerms] in the text.
/// If there are none, the text highlights the words of the query too.
///
/// A system message, or one without a sender, shows the image and name of its
/// channel in place of the sender's. If the channel has no name, a system
/// message still shows the name of its sender.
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
    final message = props.message;
    final enabled = props.onTap != null;

    return _MessageTile(
      avatar: _MessageAvatar(
        message: message,
        channel: props.channel,
      ),
      title: _MessageTitle(
        query: props.query,
        message: message,
        channel: props.channel,
        enabled: enabled,
      ),
      subtitle: _MessageText(
        query: props.query,
        message: message,
        matchedTerms: props.matchedTerms,
        enabled: enabled,
      ),
      timestamp: StreamTimestamp(
        date: message.createdAt.toLocal(),
      ),
      enabled: enabled,
      onTap: props.onTap,
    );
  }
}

// The sender of a message, or the image of its channel for a system message or
// one without a sender.
class _MessageAvatar extends StatelessWidget {
  const _MessageAvatar({
    required this.message,
    required this.channel,
  });

  final Message message;
  final ChannelModel? channel;

  @override
  Widget build(BuildContext context) {
    final sender = message.user;
    if (sender != null && !message.isSystem) {
      return StreamUserAvatar(user: sender, size: .xl);
    }

    return StreamAvatar(
      imageUrl: channel?.image,
      size: .xl,
      placeholder: (context) => Icon(context.streamIcons.users),
    );
  }
}

// The name of the sender, followed by the channel unless it is a one-to-one
// conversation.
//
// Only the channel for a message without a sender, or for a system message
// whose channel has a name.
class _MessageTitle extends StatelessWidget {
  const _MessageTitle({
    required this.query,
    required this.message,
    required this.channel,
    required this.enabled,
  });

  final String query;
  final Message message;
  final ChannelModel? channel;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final currentUser = StreamChat.of(context).currentUser;
    final sender = message.user;

    // Only some members are loaded, so a "+ N" would be the wrong count.
    final channelName = channel?.formatName(
      currentUser: currentUser,
      maxMembers: channel?.members?.length ?? 0,
    );

    final showsChannelOnly = message.isSystem && channelName != null;
    if (sender == null || showsChannelOnly) {
      return UnifiedSearchHighlightedText(
        channelName ?? context.translations.noTitleText,
        query: query,
        enabled: enabled,
      );
    }

    final isCurrentUser = sender.id == currentUser?.id;
    final senderName = isCurrentUser ? context.translations.youText : sender.name;

    final isOneToOne = channel?.isOneToOne ?? false;
    if (channelName == null || isOneToOne) {
      return UnifiedSearchHighlightedText(
        senderName,
        query: query,
        enabled: enabled,
      );
    }

    final channelNameStyle = TextStyle(
      color: enabled ? context.streamColorScheme.textSecondary : null,
      fontWeight: .normal,
    );

    return UnifiedSearchHighlightedText.rich(
      TextSpan(
        text: senderName,
        children: [
          TextSpan(
            text: ' · $channelName',
            style: channelNameStyle,
          ),
        ],
      ),
      query: query,
      enabled: enabled,
    );
  }
}

// The text of a message on one line, cut so that its first match shows.
class _MessageText extends StatelessWidget {
  const _MessageText({
    required this.query,
    required this.message,
    required this.matchedTerms,
    required this.enabled,
  });

  final String query;
  final Message message;
  final List<String> matchedTerms;
  final bool enabled;

  static final _whitespace = RegExp(r'\s+');

  @override
  Widget build(BuildContext context) {
    final text = message.text ?? '';

    return UnifiedSearchExcerpt(
      text.replaceAll(_whitespace, ' ').trim(),
      query: query,
      matchedTerms: matchedTerms,
      enabled: enabled,
      matchStyle: const TextStyle(fontWeight: .w600),
    );
  }
}

// The layout of a message row, with its text dimmed when it is disabled.
class _MessageTile extends StatelessWidget {
  const _MessageTile({
    required this.avatar,
    required this.title,
    required this.subtitle,
    required this.timestamp,
    required this.enabled,
    required this.onTap,
  });

  final Widget avatar;
  final Widget title;
  final Widget subtitle;
  final Widget timestamp;
  final bool enabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;
    final textTheme = context.streamTextTheme;
    final colorScheme = context.streamColorScheme;

    final disabledColor = enabled ? null : colorScheme.textDisabled;
    final effectiveTitleStyle = textTheme.headingSm.copyWith(color: disabledColor ?? colorScheme.textPrimary);
    final effectiveSubtitleStyle = textTheme.captionDefault.copyWith(color: disabledColor ?? colorScheme.textSecondary);
    final effectiveTimestampStyle = textTheme.captionDefault.copyWith(color: disabledColor ?? colorScheme.textTertiary);

    final titleRow = Row(
      spacing: spacing.md,
      children: [
        Expanded(
          child: DefaultTextStyle.merge(
            style: effectiveTitleStyle,
            child: title,
          ),
        ),
        DefaultTextStyle.merge(
          style: effectiveTimestampStyle,
          child: timestamp,
        ),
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
                    DefaultTextStyle.merge(
                      style: effectiveSubtitleStyle,
                      child: subtitle,
                    ),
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
