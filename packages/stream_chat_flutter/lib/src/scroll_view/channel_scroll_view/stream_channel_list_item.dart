import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';

import '../../../stream_chat_flutter.dart';
import '../../misc/empty_widget.dart';

/// A widget that displays a channel preview.
///
/// This widget is intended to be used as a Tile in [StreamChannelListView].
///
/// It shows the last message of the channel, the last message time, the unread
/// message count, the typing indicator, the sending indicator and the channel
/// avatar.
///
/// Internally uses [StreamListTileContainer] from the core design system for
/// consistent visual presentation.
///
/// See also:
/// * [StreamChannelAvatar]
/// * [StreamChannelName]
class StreamChannelListItem extends StatelessWidget {
  /// Creates a new instance of [StreamChannelListItem] widget.
  StreamChannelListItem({
    super.key,
    required Channel channel,
    GestureTapCallback? onTap,
    GestureLongPressCallback? onLongPress,
    bool selected = false,
  }) : assert(
         channel.state != null,
         'Channel ${channel.id} is not initialized',
       ),
       props = .new(
         channel: channel,
         onTap: onTap,
         onLongPress: onLongPress,
         selected: selected,
       );

  /// The properties for the channel list item.
  final StreamChannelListItemProps props;

  /// Creates a copy of this tile but with the given fields replaced with
  /// the new values.
  StreamChannelListItem copyWith({
    Key? key,
    Channel? channel,
    VoidCallback? onTap,
    VoidCallback? onLongPress,
    bool? selected,
  }) {
    return StreamChannelListItem(
      key: key ?? this.key,
      channel: channel ?? props.channel,
      onTap: onTap ?? props.onTap,
      onLongPress: onLongPress ?? props.onLongPress,
      selected: selected ?? props.selected,
    );
  }

  @override
  Widget build(BuildContext context) {
    final builder = context.chatComponentBuilder<StreamChannelListItemProps>();
    return builder?.call(context, props) ?? _DefaultStreamChannelListItem(props: props);
  }
}

/// Properties for configuring a [StreamChannelListItem].
///
/// This class holds all the configuration options for a channel list item,
/// allowing them to be passed through the [StreamComponentFactory].
///
/// See also:
///
///  * [StreamChannelListItem], which uses these properties.
///  * [DefaultStreamChannelListItem], the default implementation.
class StreamChannelListItemProps {
  /// Creates properties for a channel list item.
  const StreamChannelListItemProps({
    required this.channel,
    this.leading,
    this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.onLongPress,
    this.sendingIndicatorBuilder,
    this.selected = false,
  });

  /// The channel to display.
  final Channel channel;

  /// A widget to display as the avatar.
  ///
  /// Defaults to [StreamChannelAvatar].
  final Widget? leading;

  /// The primary content of the list tile.
  ///
  /// Defaults to [StreamChannelName].
  final Widget? title;

  /// Additional content displayed below the title.
  ///
  /// Defaults to [ChannelListTileSubtitle] which shows typing indicators,
  /// draft messages, or the last message preview.
  final Widget? subtitle;

  /// A widget to display as the timestamp.
  ///
  /// Defaults to [ChannelLastMessageDate].
  final Widget? trailing;

  /// Called when the user taps this list tile.
  final GestureTapCallback? onTap;

  /// Called when the user long-presses on this list tile.
  final GestureLongPressCallback? onLongPress;

  /// The widget builder for the sending indicator.
  ///
  /// `Message` is the last message in the channel. Use it to determine the
  /// status using [Message.state].
  final Widget Function(BuildContext, Message)? sendingIndicatorBuilder;

  /// True if the tile is in a selected state.
  final bool selected;
}

class _DefaultStreamChannelListItem extends StatelessWidget {
  const _DefaultStreamChannelListItem({
    required this.props,
  });

  final StreamChannelListItemProps props;

  @override
  Widget build(BuildContext context) {
    final channelState = props.channel.state!;

    final avatar = props.leading ?? StreamChannelAvatar(channel: props.channel, size: .xl);
    final titleWidget = props.title ?? StreamChannelName(channel: props.channel);
    final subtitleWidget =
        props.subtitle ??
        ChannelListTileSubtitle(
          channel: props.channel,
          sendingIndicatorBuilder: props.sendingIndicatorBuilder,
        );
    final timestampWidget = props.trailing ?? ChannelLastMessageDate(channel: props.channel);

    return BetterStreamBuilder(
      initialData: (
        isMuted: props.channel.isMuted,
        isPinned: props.channel.isPinned,
        unreadCount: channelState.unreadCount,
        softUnread: channelState.softUnread,
      ),
      stream: Rx.combineLatest4(
        props.channel.isMutedStream,
        props.channel.isPinnedStream,
        channelState.unreadCountStream,
        channelState.softUnreadStream,
        (isMuted, isPinned, unreadCount, softUnread) => (
          isMuted: isMuted,
          isPinned: isPinned,
          unreadCount: unreadCount,
          softUnread: softUnread,
        ),
      ),
      builder: (context, state) => StreamChannelListTile(
        avatar: avatar,
        title: titleWidget,
        subtitle: subtitleWidget,
        timestamp: timestampWidget,
        unreadCount: state.unreadCount,
        softUnread: state.softUnread,
        isMuted: state.isMuted,
        isPinned: state.isPinned,
        onTap: props.onTap,
        onLongPress: props.onLongPress,
        selected: props.selected,
      ),
    );
  }
}

/// A widget that displays a channel list tile.
/// It's the basic component for [StreamChannelListItem] without any of the logic.
/// It can be used to fully customize the list tile data being shown.
class StreamChannelListTile extends StatelessWidget {
  /// Creates a new instance of [StreamChannelListTile] widget.
  const StreamChannelListTile({
    super.key,
    required this.avatar,
    required this.title,
    this.subtitle,
    this.timestamp,
    this.unreadCount = 0,
    this.softUnread = false,
    this.isMuted = false,
    this.isPinned = false,
    this.onTap,
    this.onLongPress,
    this.selected = false,
    this.enabled = true,
  });

  /// The avatar widget displayed at the leading edge.
  ///
  /// Typically a [StreamAvatar], [StreamAvatarGroup], or an avatar wrapped
  /// in a [StreamOnlineIndicator].
  final Widget avatar;

  /// The channel title widget.
  ///
  /// Typically a [Text] widget with the channel name. The default text style
  /// is provided by the theme's title style via [DefaultTextStyle].
  final Widget title;

  /// The message preview widget displayed below the title.
  ///
  /// Typically a [Text] widget with the last message, but can be any widget
  /// for richer content (e.g., icons, read receipts, sender prefix).
  final Widget? subtitle;

  /// The timestamp widget displayed in the trailing section of the title row.
  ///
  /// Typically a [Text] widget with a formatted date string. The default text
  /// style is provided by the theme's timestamp style via [DefaultTextStyle].
  final Widget? timestamp;

  /// The number of unread messages.
  ///
  /// When greater than zero, a [StreamBadgeNotification] is displayed.
  final int unreadCount;

  /// Whether the channel was marked unread without picking a message.
  ///
  /// When true and [unreadCount] is `0`, an unread dot is displayed in place
  /// of the count badge.
  final bool softUnread;

  /// Whether the channel is muted.
  ///
  /// When true, a mute icon is displayed in the title or subtitle.
  final bool isMuted;

  /// Whether the channel is pinned by the current user.
  ///
  /// When true, a pin icon is displayed alongside the mute icon.
  final bool isPinned;

  /// Called when the list item is tapped.
  final VoidCallback? onTap;

  /// Called when the list item is long-pressed.
  final VoidCallback? onLongPress;

  /// Whether the list item is in a selected state.
  final bool selected;

  /// Whether the tile is interactive.
  ///
  /// When false, the tile ignores taps and long presses, and shows its text and
  /// icons in the disabled color.
  ///
  /// Defaults to `true`.
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final icons = context.streamIcons;
    final spacing = context.streamSpacing;
    final a11y = context.translations.accessibility;

    final channelListItemTheme = StreamChannelListItemTheme.of(context);
    final defaults = _StreamChannelListItemThemeDefaults(context);

    final disabledColor = enabled ? null : context.streamColorScheme.textDisabled;

    final titleStyle = channelListItemTheme.titleStyle ?? defaults.titleStyle;
    final effectiveTitleStyle = titleStyle.copyWith(color: disabledColor);
    final subtitleStyle = channelListItemTheme.subtitleStyle ?? defaults.subtitleStyle;
    final effectiveSubtitleStyle = subtitleStyle.copyWith(color: disabledColor);
    final basePreviewTextTheme = defaults.messagePreviewTextTheme.merge(StreamMessagePreviewTextTheme.of(context));
    final previewTextTheme = basePreviewTextTheme.merge(channelListItemTheme.messagePreviewTextTheme);
    final disabledPreviewTextTheme = StreamMessagePreviewTextThemeData(
      draftPrefixStyle: TextStyle(color: disabledColor),
      senderPrefixStyle: TextStyle(color: disabledColor),
      deletedContentStyle: TextStyle(color: disabledColor),
      iconColor: disabledColor,
    );
    final effectiveMessagePreviewTextTheme = switch (enabled) {
      true => previewTextTheme,
      false => previewTextTheme.merge(disabledPreviewTextTheme),
    };
    final timestampStyle = channelListItemTheme.timestampStyle ?? defaults.timestampStyle;
    final effectiveTimestampStyle = timestampStyle.copyWith(color: disabledColor);
    final effectiveAttributePosition = channelListItemTheme.attributePosition ?? defaults.attributePosition;

    final channelAttributes = [
      if (isMuted) Icon(icons.mute, semanticLabel: a11y.channelMutedLabel),
      if (isPinned) Icon(icons.pin, semanticLabel: a11y.channelPinnedLabel),
    ];

    Widget? attributesRow;
    if (channelAttributes.isNotEmpty) {
      attributesRow = IconTheme.merge(
        data: .new(size: 20, color: disabledColor ?? context.streamColorScheme.textTertiary),
        child: Row(
          mainAxisSize: .min,
          spacing: spacing.xxs,
          children: channelAttributes,
        ),
      );
    }

    final titleTrailing = effectiveAttributePosition == .inlineTitle ? attributesRow : null;
    final subtitleTrailing = effectiveAttributePosition == .trailingBottom ? attributesRow : null;

    final listItem = Padding(
      padding: EdgeInsets.all(spacing.xxs),
      child: StreamListTileTheme(
        data: StreamListTileThemeData(
          contentPadding: EdgeInsets.all(spacing.sm),
          backgroundColor: channelListItemTheme.backgroundColor,
        ),
        child: StreamListTileContainer(
          onTap: onTap,
          onLongPress: onLongPress,
          selected: selected,
          enabled: enabled,
          child: Row(
            mainAxisSize: .min,
            spacing: spacing.md,
            children: [
              avatar,
              Expanded(
                child: Column(
                  mainAxisSize: .min,
                  spacing: spacing.xxs,
                  crossAxisAlignment: .start,
                  children: [
                    _TitleRow(
                      title: title,
                      titleTrailing: titleTrailing,
                      timestamp: timestamp,
                      unreadCount: unreadCount,
                      softUnread: softUnread,
                      titleStyle: effectiveTitleStyle,
                      timestampStyle: effectiveTimestampStyle,
                    ),
                    if (subtitle != null || subtitleTrailing != null)
                      _SubtitleRow(
                        subtitle: subtitle,
                        subtitleTrailing: subtitleTrailing,
                        subtitleStyle: effectiveSubtitleStyle,
                        messagePreviewTextTheme: effectiveMessagePreviewTextTheme,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    return MergeSemantics(child: listItem);
  }
}

class _TitleRow extends StatelessWidget {
  const _TitleRow({
    required this.title,
    this.titleTrailing,
    this.timestamp,
    required this.unreadCount,
    required this.softUnread,
    required this.titleStyle,
    required this.timestampStyle,
  });

  final Widget title;
  final Widget? titleTrailing;
  final Widget? timestamp;
  final int unreadCount;
  final bool softUnread;
  final TextStyle titleStyle;
  final TextStyle timestampStyle;

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;
    final a11y = context.translations.accessibility;

    return Row(
      mainAxisSize: .min,
      spacing: spacing.md,
      children: [
        Expanded(
          child: Row(
            mainAxisSize: .min,
            spacing: spacing.xs,
            children: [
              Flexible(
                child: DefaultTextStyle.merge(
                  style: titleStyle,
                  maxLines: 1,
                  overflow: .ellipsis,
                  child: title,
                ),
              ),
              ?titleTrailing,
            ],
          ),
        ),
        if (timestamp != null || unreadCount > 0 || softUnread)
          Row(
            mainAxisSize: .min,
            spacing: spacing.xs,
            children: [
              if (timestamp case final timestamp?) DefaultTextStyle.merge(style: timestampStyle, child: timestamp),
              if (unreadCount > 0)
                StreamBadgeNotification(
                  label: '$unreadCount',
                  semanticLabel: a11y.unreadMessagesLabel(count: unreadCount),
                )
              else if (softUnread)
                StreamBadgeNotification.dot(
                  semanticLabel: a11y.channelMarkedUnreadLabel,
                ),
            ],
          ),
      ],
    );
  }
}

class _SubtitleRow extends StatelessWidget {
  const _SubtitleRow({
    required this.subtitle,
    this.subtitleTrailing,
    required this.subtitleStyle,
    required this.messagePreviewTextTheme,
  });

  final Widget? subtitle;
  final Widget? subtitleTrailing;
  final TextStyle subtitleStyle;
  final StreamMessagePreviewTextThemeData messagePreviewTextTheme;

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;

    return Row(
      mainAxisSize: .min,
      spacing: spacing.md,
      children: [
        Flexible(
          child: DefaultTextStyle.merge(
            style: subtitleStyle,
            maxLines: 1,
            overflow: .ellipsis,
            child: StreamMessagePreviewTextTheme(
              data: messagePreviewTextTheme,
              child: subtitle ?? const Empty(),
            ),
          ),
        ),
        ?subtitleTrailing,
      ],
    );
  }
}

class _StreamChannelListItemThemeDefaults extends StreamChannelListItemThemeData {
  _StreamChannelListItemThemeDefaults(this._context);

  final BuildContext _context;

  late final _colorScheme = _context.streamColorScheme;
  late final _textTheme = _context.streamTextTheme;

  @override
  AttributePosition get attributePosition => .inlineTitle;

  @override
  TextStyle get titleStyle => _textTheme.headingSm.copyWith(color: _colorScheme.textPrimary);

  @override
  TextStyle get subtitleStyle => _textTheme.captionDefault.copyWith(color: _colorScheme.textSecondary);

  @override
  StreamMessagePreviewTextThemeData get messagePreviewTextTheme => StreamMessagePreviewTextThemeData(
    senderPrefixStyle: TextStyle(color: _colorScheme.textTertiary),
    deletedContentStyle: TextStyle(color: _colorScheme.textTertiary),
  );

  @override
  TextStyle get timestampStyle => _textTheme.captionDefault.copyWith(color: _colorScheme.textTertiary);

  @override
  Color get borderColor => _colorScheme.borderSubtle;
}

/// Shows the delivery status icon + "You:" prefix for outgoing messages in
/// the channel list.
///
/// Unlike [StreamSendingIndicator], this widget does not show a read count
/// number. It only shows:
/// - Clock icon + "You:" (sending)
/// - Single check + "You:" (sent)
/// - Double check grey + "You:" (delivered)
/// - Double check blue + "You:" (read)
class _ChannelListDeliveryStatus extends StatelessWidget {
  const _ChannelListDeliveryStatus({
    required this.channel,
    required this.message,
  });

  final Channel channel;
  final Message message;

  @override
  Widget build(BuildContext context) {
    return BetterStreamBuilder<List<Read>>(
      stream: channel.state?.readStream,
      initialData: channel.state?.read,
      builder: (context, data) {
        final isRead = data.readsOf(message: message).isNotEmpty;
        final isDelivered = data.deliveriesOf(message: message).isNotEmpty;

        return StreamSendingIndicator(
          size: 16,
          message: message,
          isMessageRead: isRead,
          isMessageDelivered: isDelivered,
        );
      },
    );
  }
}

/// A widget that displays the date of a channel's latest previewable sent
/// message.
///
/// Displays nothing when there is none — including when the loaded message
/// window is empty or fully filtered (e.g. a small `messageLimit` on the
/// channel query), matching the subtitle's empty state. Drafts are ignored —
/// they have no sent date — so this is not always the message the preview
/// subtitle shows: with a draft the subtitle previews the draft while this
/// still dates the last sent message. Deliberately not [Channel.lastMessageAt],
/// which survives a truncated channel.
class ChannelLastMessageDate extends StatelessWidget {
  /// Creates a new instance of the [ChannelLastMessageDate] widget.
  ChannelLastMessageDate({
    super.key,
    required this.channel,
    this.textStyle,
    this.formatter,
  }) : assert(
         channel.state != null,
         'Channel ${channel.id} is not initialized',
       );

  /// The channel to display the last message date for.
  final Channel channel;

  /// The style of the text displayed
  final TextStyle? textStyle;

  /// The formatter to format the date.
  final DateFormatter? formatter;

  @override
  Widget build(BuildContext context) {
    return _ChannelLastMessageDateContent(
      channel: channel,
      textStyle: textStyle,
      formatter: formatter,
    );
  }
}

/// Holds the resolver cache so [ChannelLastMessageDate] can stay stateless.
class _ChannelLastMessageDateContent extends StatefulWidget {
  const _ChannelLastMessageDateContent({
    required this.channel,
    this.textStyle,
    this.formatter,
  });

  final Channel channel;
  final TextStyle? textStyle;
  final DateFormatter? formatter;

  @override
  State<_ChannelLastMessageDateContent> createState() => _ChannelLastMessageDateContentState();
}

class _ChannelLastMessageDateContentState extends State<_ChannelLastMessageDateContent> with _LastMessageResolver {
  @override
  Widget build(BuildContext context) {
    final channelState = widget.channel.state;
    if (channelState == null) return const Empty();

    final currentUser = widget.channel.client.state.currentUser;
    final predicate = _defaultLastMessagePredicateForUser(currentUser?.id);

    return BetterStreamBuilder<List<Message>>(
      stream: channelState.messagesStream,
      initialData: channelState.messages,
      builder: (context, messages) {
        // Drafts are ignored, unlike in the subtitle: they have no sent date.
        final lastMessage = resolveLastMessage(channelState, messages, predicate);
        if (lastMessage == null) return const Empty();

        return StreamTimestamp(
          date: lastMessage.createdAt.toLocal(),
          style: widget.textStyle,
          formatter: widget.formatter,
        );
      },
    );
  }
}

/// A widget that displays the subtitle for [StreamChannelListItem].
///
/// Shows typing indicators, draft messages, or the last message preview.
/// The delivery status prefix (icon + "You:") is only shown when the subtitle
/// displays an actual sent message from the current user (not for drafts or
/// typing indicators).
class ChannelListTileSubtitle extends StatelessWidget {
  /// Creates a new instance of [StreamChannelListTileSubtitle] widget.
  ChannelListTileSubtitle({
    super.key,
    required this.channel,
    this.textStyle,
    this.sendingIndicatorBuilder,
  }) : assert(
         channel.state != null,
         'Channel ${channel.id} is not initialized',
       );

  /// The channel to create the subtitle from.
  final Channel channel;

  /// The style of the text displayed
  final TextStyle? textStyle;

  /// The widget builder for the sending indicator.
  ///
  /// `Message` is the last message in the channel. Use it to determine the
  /// status using [Message.state].
  final Widget Function(BuildContext, Message)? sendingIndicatorBuilder;

  @override
  Widget build(BuildContext context) {
    return StreamTypingIndicator(
      channel: channel,
      style: textStyle,
      alternativeWidget: _ChannelLastMessageWithStatus(
        channel: channel,
        textStyle: textStyle,
        sendingIndicatorBuilder: sendingIndicatorBuilder,
      ),
    );
  }
}

/// Combines the delivery status prefix with the last message text.
///
/// Shows the delivery status only when the displayed content is an actual
/// sent message from the current user (not a draft).
class _ChannelLastMessageWithStatus extends StatefulWidget {
  const _ChannelLastMessageWithStatus({
    required this.channel,
    this.textStyle,
    this.sendingIndicatorBuilder,
  });

  final Channel channel;
  final TextStyle? textStyle;
  final Widget Function(BuildContext, Message)? sendingIndicatorBuilder;

  @override
  State<_ChannelLastMessageWithStatus> createState() => _ChannelLastMessageWithStatusState();
}

class _ChannelLastMessageWithStatusState extends State<_ChannelLastMessageWithStatus> with _LastMessageResolver {
  @override
  Widget build(BuildContext context) {
    final channelState = widget.channel.state;
    if (channelState == null) return const Empty();

    final currentUser = widget.channel.client.state.currentUser;
    final predicate = _defaultLastMessagePredicateForUser(currentUser?.id);

    return BetterStreamBuilder<(Draft?, List<Message>)>(
      stream: CombineLatestStream.combine2(
        channelState.draftStream,
        channelState.messagesStream,
        (draft, messages) => (draft, messages),
      ),
      initialData: (channelState.draft, channelState.messages),
      builder: (context, data) {
        final spacing = context.streamSpacing;

        final (draft, messages) = data;

        final config = StreamChatConfiguration.maybeOf(context);
        final draftMessagesEnabled = config?.draftMessagesEnabled == true;

        // If there's a draft, show only the draft preview (no delivery status).
        if (draft?.message case final draftMessage? when draftMessagesEnabled) {
          return StreamDraftMessagePreviewText(
            draftMessage: draftMessage,
            textStyle: widget.textStyle,
          );
        }

        final latestLastMessage = resolveLastMessage(channelState, messages, predicate);
        if (latestLastMessage == null) {
          return Text(
            context.translations.emptyMessagesText,
            style: (widget.textStyle ?? const TextStyle()).copyWith(color: context.streamColorScheme.textTertiary),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          );
        }

        final isOwnMessage = currentUser != null && latestLastMessage.user?.id == currentUser.id;
        final showsDeliveryStatus = isOwnMessage && !latestLastMessage.isDeleted && !latestLastMessage.isSystem;

        // Show delivery status prefix only for own messages.
        Widget? deliveryPrefix;
        if (showsDeliveryStatus) {
          if (widget.sendingIndicatorBuilder case final builder?) {
            deliveryPrefix = builder(context, latestLastMessage);
          } else if (widget.channel.canUseReadReceipts || latestLastMessage.state.isOutgoing) {
            deliveryPrefix = _ChannelListDeliveryStatus(
              channel: widget.channel,
              message: latestLastMessage,
            );
          }

          if (deliveryPrefix != null) deliveryPrefix = ExcludeSemantics(child: deliveryPrefix);
        }

        return Row(
          spacing: spacing.xxs,
          children: [
            ?deliveryPrefix,
            Flexible(
              child: StreamMessagePreviewText(
                message: latestLastMessage,
                textStyle: widget.textStyle,
                channel: channelState.channelState.channel,
              ),
            ),
          ],
        );
      },
    );
  }
}

/// A widget that displays the last message of a channel.
class ChannelLastMessageText extends StatefulWidget {
  /// Creates a new instance of [ChannelLastMessageText] widget.
  ChannelLastMessageText({
    super.key,
    required this.channel,
    this.textStyle,
    LastMessagePredicate? lastMessagePredicate,
  }) : assert(
         channel.state != null,
         'Channel ${channel.id} is not initialized',
       ),
       lastMessagePredicate =
           lastMessagePredicate ?? _defaultLastMessagePredicateForUser(channel.client.state.currentUser?.id);

  /// The channel to display the last message of.
  final Channel channel;

  /// The style of the text displayed
  final TextStyle? textStyle;

  /// The predicate to determine if the message should be considered for the
  /// last message.
  ///
  /// This predicate is used to filter out messages that should not be
  /// considered for the last message.
  final LastMessagePredicate lastMessagePredicate;

  @override
  State<ChannelLastMessageText> createState() => _ChannelLastMessageTextState();
}

// The default predicate to determine if the message should be
// considered for the last message.
//
// Deliberately looser than `MessageRules.canUpdateChannelLastMessageAt` (the
// rules deciding what bumps `last_message_at`, the channel list's sort key):
// system messages under `skip_last_msg_update_for_system_msgs` and
// restricted-visibility messages stay previewable, matching the iOS and
// Android SDKs, even though the row's content can then be newer than the
// position it is sorted at.
LastMessagePredicate _defaultLastMessagePredicateForUser(String? currentUserId) {
  return (Message message) {
    final isMyMessage = currentUserId != null && message.user?.id == currentUserId;
    if (message.shadowed && !isMyMessage) return false;
    if (message.isError) return false;
    if (message.isEphemeral) return false;
    return true;
  };
}

class _ChannelLastMessageTextState extends State<ChannelLastMessageText> with _LastMessageResolver {
  @override
  Widget build(BuildContext context) {
    final channelState = widget.channel.state;
    if (channelState == null) return const Empty();

    return BetterStreamBuilder<(Draft?, List<Message>)>(
      stream: CombineLatestStream.combine2(
        channelState.draftStream,
        channelState.messagesStream,
        (draft, messages) => (draft, messages),
      ),
      initialData: (channelState.draft, channelState.messages),
      builder: (context, data) {
        final (draft, messages) = data;

        // Prioritize the draft message if it exists.
        if (draft?.message case final draftMessage?) {
          return StreamDraftMessagePreviewText(
            draftMessage: draftMessage,
            textStyle: widget.textStyle,
          );
        }

        // Otherwise, show the channel last message if it exists.
        final latestLastMessage = resolveLastMessage(channelState, messages, widget.lastMessagePredicate);
        if (latestLastMessage == null) {
          return Text(
            maxLines: 1,
            context.translations.emptyMessagesText,
            style: widget.textStyle,
            overflow: TextOverflow.ellipsis,
          );
        }

        return StreamMessagePreviewText(
          message: latestLastMessage,
          textStyle: widget.textStyle,
          channel: channelState.channelState.channel,
        );
      },
    );
  }
}

/// Resolves the message a channel preview should reflect, shared by the
/// widgets rendering it so they always agree on it.
mixin _LastMessageResolver<T extends StatefulWidget> on State<T> {
  Message? _currentLastMessage;
  ChannelClientState? _currentChannelState;

  /// Returns the newest message in [messages] passing [predicate], or `null`
  /// when there is nothing to preview.
  ///
  /// While the channel is not up to date (e.g. Channel.query(idAround:)
  /// truncates state mid-load), falls back to the last message seen while it
  /// was, so the preview still shows the actual latest message.
  Message? resolveLastMessage(
    ChannelClientState channelState,
    List<Message> messages,
    LastMessagePredicate predicate,
  ) {
    // List items are unkeyed, so reordering rebinds this State to another
    // channel. Drop the cache so the previous channel's message can never be
    // used as a fallback for this one.
    if (_currentChannelState != channelState) {
      _currentChannelState = channelState;
      _currentLastMessage = null;
    }

    // The predicate can change while the cache is held; a message it no longer
    // accepts must not come back as the fallback.
    if (_currentLastMessage case final cached? when !predicate(cached)) {
      _currentLastMessage = null;
    }

    final message = messages.lastWhereOrNull(predicate);
    if (!channelState.isUpToDate) return [message, _currentLastMessage].latest;

    return _currentLastMessage = message;
  }
}

extension on Iterable<Message?> {
  Message? get latest {
    return reduce((a, b) {
      if (a == null) return b;
      if (b == null) return a;

      if (a.createdAt.isAfter(b.createdAt)) return a;
      return b;
    });
  }
}
