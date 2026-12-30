import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import '../../../stream_chat_flutter.dart';

/// A row for a user result of a unified search.
///
/// Ignores taps when [onTap] is null or [user] is the current user.
@internal
class UnifiedSearchUserResult extends StatelessWidget {
  /// Creates a row for [user].
  const UnifiedSearchUserResult({
    super.key,
    required this.query,
    required this.user,
    this.onTap,
  });

  /// The searched text, whose words the row highlights.
  final String query;

  /// The user, as the search returned it.
  final User user;

  /// Called when the row is tapped.
  final StreamUnifiedSearchUserTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isCurrentUser = user.id == StreamChat.of(context).currentUser?.id;

    VoidCallback? onItemTap;
    if (onTap case final onTap? when !isCurrentUser) {
      onItemTap = () => onTap(context, .new(user: user));
    }

    return Material(
      type: .transparency,
      child: StreamUnifiedSearchUserItem(
        query: query,
        user: user,
        onTap: onItemTap,
      ),
    );
  }
}

/// A row for a channel result of a unified search.
///
/// Ignores taps when [onTap] is null or [channel] has no channel model.
@internal
class UnifiedSearchChannelResult extends StatelessWidget {
  /// Creates a row for [channel].
  const UnifiedSearchChannelResult({
    super.key,
    required this.query,
    required this.channel,
    this.onTap,
  });

  /// The searched text, whose words the row highlights.
  final String query;

  /// The channel, as the search returned it.
  final ChannelState channel;

  /// Called when the row is tapped.
  final StreamUnifiedSearchChannelTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final channelModel = channel.channel;

    VoidCallback? onItemTap;
    if (onTap case final onTap? when channelModel != null) {
      onItemTap = () {
        final client = StreamChat.of(context).client;
        final tappedChannel = client.channel(channelModel.type, id: channelModel.id);
        onTap(context, .new(channel: tappedChannel));
      };
    }

    return Material(
      type: .transparency,
      child: StreamUnifiedSearchChannelItem(
        query: query,
        channel: channel,
        onTap: onItemTap,
      ),
    );
  }
}

/// A row for a message result of a unified search.
///
/// Ignores taps when [onTap] is null or the channel of [result] is unknown.
@internal
class UnifiedSearchMessageResult extends StatelessWidget {
  /// Creates a row for [result].
  const UnifiedSearchMessageResult({
    super.key,
    required this.query,
    required this.result,
    this.onTap,
  });

  /// The searched text, whose words the row highlights.
  final String query;

  /// The message and its channel, as the search returned them.
  final SearchMessageResult result;

  /// Called when the row is tapped.
  final StreamUnifiedSearchMessageTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final message = result.message;
    final channelModel = result.channel;
    final matchedTerms = result.matchedTerms;

    VoidCallback? onItemTap;
    if (onTap case final onTap? when channelModel != null) {
      onItemTap = () {
        final client = StreamChat.of(context).client;
        final channel = client.channel(channelModel.type, id: channelModel.id);
        onTap(context, .new(channel: channel, message: message));
      };
    }

    return Material(
      type: .transparency,
      child: StreamUnifiedSearchMessageItem(
        query: query,
        message: message,
        channel: channelModel,
        matchedTerms: matchedTerms,
        onTap: onItemTap,
      ),
    );
  }
}
