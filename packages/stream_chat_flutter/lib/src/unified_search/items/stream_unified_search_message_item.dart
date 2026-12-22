import 'package:flutter/material.dart';

import '../../../stream_chat_flutter.dart';
import 'unified_search_channel_avatar.dart';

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
    ChannelModel? channel,
    String query = '',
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
    this.channel,
    this.query = '',
    this.onTap,
  });

  /// The message that matched.
  final Message message;

  /// The channel [message] was sent in.
  ///
  /// Null when the result came without it. Comes with up to four of its
  /// members when the search asks for them.
  final ChannelModel? channel;

  /// The searched text, whose words the default row shows in bold.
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
/// Shows who sent it, the group channel it was sent in, when, and its text
/// with the words that match [StreamUnifiedSearchMessageItemProps.query] in
/// bold. A system message shows its channel in place of a sender.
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
              style: TextStyle(color: colorScheme.textSecondary, fontWeight: .normal),
            ),
        ],
      ),
    };

    final leading = switch ((isSystem, sender)) {
      (false, final sender?) => StreamUserAvatar(user: sender, size: .xl, showOnlineIndicator: false),
      _ => UnifiedSearchChannelAvatar(channel: channel, members: members),
    };

    final highlightedText = _highlightMatches(
      message.text ?? '',
      props.query,
      const TextStyle(fontWeight: .w600),
    );

    return StreamChannelListTile(
      avatar: leading,
      title: Text.rich(title),
      subtitle: Text.rich(highlightedText),
      timestamp: StreamTimestamp(date: message.createdAt.toLocal()),
      onTap: props.onTap,
    );
  }
}

final _whitespace = RegExp(r'\s+');
final _word = RegExp(r'[\p{L}\p{M}\p{N}_]+', unicode: true);

// [text] in lowercase without accents, so "Éditer" and "editer" compare equal.
String _fold(String text) => text.toLowerCase().diacriticsInsensitive;

// [text] with each word that starts with a word of [query] in [matchStyle].
//
// Matching ignores case, accents and punctuation, so "@editer" matches
// "éditer".
TextSpan _highlightMatches(String text, String query, TextStyle matchStyle) {
  final queryWords = [
    for (final part in _fold(query).split(_whitespace))
      for (final match in _word.allMatches(part))
        // A single letter counts only on its own, not as the "t" of "don't".
        if (match.group(0) case final word? when word.length > 1 || word == part) word,
  ];
  if (queryWords.isEmpty || text.isEmpty) return TextSpan(text: text);

  final spans = <TextSpan>[];
  var start = 0;
  for (final match in _word.allMatches(text)) {
    final word = _fold(match.group(0)!);
    if (!queryWords.any(word.startsWith)) continue;

    if (match.start > start) spans.add(TextSpan(text: text.substring(start, match.start)));
    spans.add(TextSpan(text: match.group(0), style: matchStyle));
    start = match.end;
  }
  if (start < text.length) spans.add(TextSpan(text: text.substring(start)));

  return TextSpan(children: spans);
}
