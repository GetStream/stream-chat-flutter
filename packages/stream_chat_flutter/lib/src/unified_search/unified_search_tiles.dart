import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

import '../../stream_chat_flutter.dart';

/// The number of results each section of a unified search shows before its
/// "see all" link, unless set otherwise.
const defaultUnifiedSearchPreviewItemCount = 3;

/// A row for one result of a unified search, whichever kind it is.
///
/// A result whose callback is null cannot be picked, and neither can the
/// current user.
class UnifiedSearchResultTile extends StatelessWidget {
  /// Creates a row for [item], a message, user or channel result.
  const UnifiedSearchResultTile({
    super.key,
    required this.item,
    required this.query,
    this.onChannelTap,
    this.onMessageTap,
    this.onUserTap,
  });

  /// The result, as the search returned it.
  final Object? item;

  /// The searched text, whose words a message result shows in bold.
  final String query;

  /// Called when a channel result is picked.
  final StreamUnifiedSearchChannelTapCallback? onChannelTap;

  /// Called when a message result is picked.
  final StreamUnifiedSearchMessageTapCallback? onMessageTap;

  /// Called when a user result is picked.
  final StreamUnifiedSearchUserTapCallback? onUserTap;

  @override
  Widget build(BuildContext context) {
    final streamChat = StreamChat.of(context);
    Channel channelOf(ChannelModel model) => streamChat.client.channel(model.type, id: model.id);

    final row = switch (item) {
      final GetMessageResponse result => StreamUnifiedSearchMessageItem(
        message: result.message,
        channel: result.channel,
        query: query,
        onTap: switch ((onMessageTap, result.channel)) {
          (final onMessageTap?, final model?) => () => onMessageTap(
            context,
            StreamUnifiedSearchMessageTapDetails(channel: channelOf(model), message: result.message),
          ),
          _ => null,
        },
      ),
      final User user => StreamUnifiedSearchUserItem(
        user: user,
        onTap: switch (onUserTap) {
          final onUserTap? when user.id != streamChat.currentUser?.id => () => onUserTap(
            context,
            StreamUnifiedSearchUserTapDetails(user: user),
          ),
          _ => null,
        },
      ),
      final ChannelState state => StreamUnifiedSearchChannelItem(
        channelState: state,
        onTap: switch ((onChannelTap, state.channel)) {
          (final onChannelTap?, final model?) => () => onChannelTap(
            context,
            StreamUnifiedSearchChannelTapDetails(channel: channelOf(model)),
          ),
          _ => null,
        },
      ),
      _ => const SizedBox.shrink(),
    };

    // The row's own surface, so its tap ripple scrolls with it.
    return Material(type: .transparency, child: row);
  }
}

/// The title of [section], such as "People".
String unifiedSearchSectionTitle(BuildContext context, SearchAllEntity section) {
  final translations = context.translations;
  return switch (section) {
    .messages => translations.unifiedSearchMessagesLabel,
    .users => translations.unifiedSearchPeopleLabel,
    _ => translations.unifiedSearchChannelsLabel,
  };
}

/// The avatar of a channel in a unified search result.
///
/// Uses the channel's image, or the other member of a direct conversation,
/// or the first members of a group.
class UnifiedSearchChannelAvatar extends StatelessWidget {
  /// Creates the avatar of [channel].
  const UnifiedSearchChannelAvatar({
    super.key,
    required this.channel,
    required this.members,
    this.size = .xl,
  });

  /// The channel, or null when the result came without it.
  final ChannelModel? channel;

  /// The members that came with the channel.
  final List<Member> members;

  /// The size of the avatar.
  final StreamAvatarGroupSize size;

  @override
  Widget build(BuildContext context) {
    final avatarSize = switch (size) {
      .lg => StreamAvatarSize.lg,
      _ => StreamAvatarSize.xl,
    };

    if (channel?.extraData['image'].safeCast<String>() case final image? when image.isNotEmpty) {
      return StreamAvatar(
        imageUrl: image,
        size: avatarSize,
        placeholder: (context) => Icon(context.streamIcons.users),
      );
    }

    final currentUserId = StreamChat.of(context).currentUser?.id;
    final users = [for (final member in members) ?member.user];

    if (isDirectConversation(channel)) {
      final other = users.firstWhereOrNull((it) => it.id != currentUserId) ?? users.firstOrNull;
      if (other != null) return StreamUserAvatar(user: other, size: avatarSize);
    }

    return StreamUserAvatarGroup(
      size: size,
      users: users.sortedBy<num>((it) => it.id == currentUserId ? 1 : 0),
    );
  }
}

/// Whether [channel] is a direct conversation between two users.
bool isDirectConversation(ChannelModel? channel) {
  if (channel == null) return false;
  return channel.id.startsWith('!members') && channel.memberCount == 2;
}

/// The name of [channel] as a search result shows it.
///
/// Uses the channel's name, or the names of its other members when it has
/// none, or its ID when it has neither.
String channelDisplayName(
  ChannelModel? channel,
  List<Member> members,
  String? currentUserId,
) {
  if (channel?.name case final name? when name.isNotEmpty) return name;

  final others = [
    for (final member in members)
      if (member.user case final user? when user.id != currentUserId) user.name,
  ];
  if (others.isNotEmpty) return others.join(', ');

  return channel?.id ?? '';
}

final _whitespace = RegExp(r'\s+');
final _word = RegExp(r'[\p{L}\p{M}\p{N}_]+', unicode: true);

// [text] in lowercase without accents, so "Éditer" and "editer" compare equal.
String _fold(String text) => text.toLowerCase().diacriticsInsensitive;

/// [text] with each word that starts with a word of [query] in [matchStyle].
///
/// Matching ignores case, accents and punctuation, so "@editer" matches
/// "éditer".
TextSpan highlightMatches(String text, String query, TextStyle matchStyle) {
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
