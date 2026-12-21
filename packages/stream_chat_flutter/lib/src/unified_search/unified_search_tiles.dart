import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

import '../../stream_chat_flutter.dart';

/// A row for a user that matched a unified search.
class UnifiedSearchUserTile extends StatelessWidget {
  /// Creates a row for [user].
  const UnifiedSearchUserTile({super.key, required this.user, this.onTap});

  /// The user that matched.
  final User user;

  /// Called when the row is tapped, or null when it can't be selected.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final username = user.extraData['username'].safeCast<String>() ?? user.id;

    return StreamListTile(
      leading: StreamUserAvatar(user: user, size: .md, showOnlineIndicator: false),
      title: Text(user.name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text('@$username', maxLines: 1, overflow: TextOverflow.ellipsis),
      onTap: onTap,
      enabled: onTap != null,
    );
  }
}

/// A row for a channel that matched a unified search.
class UnifiedSearchChannelTile extends StatelessWidget {
  /// Creates a row for [channelState].
  const UnifiedSearchChannelTile({super.key, required this.channelState, required this.onTap});

  /// The channel that matched, with up to four of its members.
  final ChannelState channelState;

  /// Called when the row is tapped.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final translations = context.translations;
    final currentUserId = StreamChat.of(context).currentUser?.id;
    final channel = channelState.channel;
    final members = channelState.members ?? channel?.members ?? const [];

    final subtitle = switch (isDirectConversation(channel)) {
      true => translations.directMessageLabel,
      false => translations.membersCountText(channel?.memberCount ?? members.length),
    };

    return StreamListTile(
      titleTextStyle: context.streamTextTheme.bodyEmphasis,
      leading: UnifiedSearchChannelAvatar(channel: channel, members: members, size: .xl),
      title: Text(
        channelDisplayName(channel, members, currentUserId),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
      onTap: onTap,
    );
  }
}

/// A row for a message that matched a unified search.
///
/// Shows who sent it, the group channel it was sent in, when, and its text
/// with the words that matched [query] in bold.
class UnifiedSearchMessageTile extends StatelessWidget {
  /// Creates a row for [result].
  const UnifiedSearchMessageTile({
    super.key,
    required this.result,
    required this.query,
    required this.onTap,
  });

  /// The message that matched, with the channel it was sent in.
  final GetMessageResponse result;

  /// The searched text, whose words are shown in bold.
  final String query;

  /// Called when the row is tapped.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.streamColorScheme;
    final translations = context.translations;
    final currentUserId = StreamChat.of(context).currentUser?.id;

    final message = result.message;
    final channel = result.channel;
    final members = channel?.members ?? const <Member>[];
    final isSystem = message.type == MessageType.system;
    final sender = message.user;

    final channelName = channelDisplayName(channel, members, currentUserId);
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
          if (!isDirectConversation(channel) && channelName.isNotEmpty && channelName != senderName)
            TextSpan(
              text: ' · $channelName',
              style: TextStyle(color: colorScheme.textSecondary, fontWeight: FontWeight.normal),
            ),
        ],
      ),
    };

    final leading = switch ((isSystem, sender)) {
      (false, final sender?) => StreamUserAvatar(user: sender, size: .xl, showOnlineIndicator: false),
      _ => UnifiedSearchChannelAvatar(channel: channel, members: members, size: .xl),
    };

    final text = message.text ?? '';

    return StreamListTile(
      titleTextStyle: context.streamTextTheme.bodyEmphasis,
      leading: leading,
      title: Text.rich(title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text.rich(
        highlightMatches(text, query, const TextStyle(fontWeight: FontWeight.w600)),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: StreamTimestamp(
        date: message.createdAt.toLocal(),
        style: context.streamTextTheme.captionDefault.copyWith(color: colorScheme.textSecondary),
      ),
      onTap: onTap,
    );
  }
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
/// none.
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
final _word = RegExp(r'[\p{L}\p{N}_]+', unicode: true);

/// [text] with each word that starts with a word of [query] in [matchStyle].
///
/// Matching ignores case.
TextSpan highlightMatches(String text, String query, TextStyle matchStyle) {
  final queryWords = query.toLowerCase().split(_whitespace).where((it) => it.isNotEmpty).toList();
  if (queryWords.isEmpty || text.isEmpty) return TextSpan(text: text);

  final spans = <TextSpan>[];
  var start = 0;
  for (final match in _word.allMatches(text)) {
    final word = match.group(0)!.toLowerCase();
    if (!queryWords.any(word.startsWith)) continue;

    if (match.start > start) spans.add(TextSpan(text: text.substring(start, match.start)));
    spans.add(TextSpan(text: match.group(0), style: matchStyle));
    start = match.end;
  }
  if (start < text.length) spans.add(TextSpan(text: text.substring(start)));

  return TextSpan(children: spans);
}
