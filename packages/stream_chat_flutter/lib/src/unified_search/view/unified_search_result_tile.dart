import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import '../../../stream_chat_flutter.dart';
import '../../misc/empty_widget.dart';

/// A row for one result of a unified search, whichever kind it is.
///
/// A result whose callback is null cannot be picked, and neither can the
/// current user.
@internal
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

  /// The searched text, whose words the row highlights.
  final String query;

  /// Called when a channel result is picked.
  final StreamUnifiedSearchChannelTapCallback? onChannelTap;

  /// Called when a message result is picked.
  final StreamUnifiedSearchMessageTapCallback? onMessageTap;

  /// Called when a user result is picked.
  final StreamUnifiedSearchUserTapCallback? onUserTap;

  @override
  Widget build(BuildContext context) {
    // The row's own surface, so its tap ripple scrolls with it.
    return Material(
      type: .transparency,
      child: switch (item) {
        final User user => _UserResult(user: user, query: query, onTap: onUserTap),
        final ChannelState state => _ChannelResult(channelState: state, query: query, onTap: onChannelTap),
        final GetMessageResponse result => _MessageResult(result: result, query: query, onTap: onMessageTap),
        _ => const Empty(),
      },
    );
  }
}

class _UserResult extends StatelessWidget {
  const _UserResult({
    required this.user,
    required this.query,
    this.onTap,
  });

  final User user;
  final String query;
  final StreamUnifiedSearchUserTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isCurrentUser = user.id == StreamChat.of(context).currentUser?.id;

    VoidCallback? onItemTap;
    if (onTap case final onTap? when !isCurrentUser) {
      final details = StreamUnifiedSearchUserTapDetails(user: user);
      onItemTap = () => onTap(context, details);
    }

    return StreamUnifiedSearchUserItem(
      user: user,
      query: query,
      onTap: onItemTap,
    );
  }
}

class _ChannelResult extends StatelessWidget {
  const _ChannelResult({
    required this.channelState,
    required this.query,
    this.onTap,
  });

  final ChannelState channelState;
  final String query;
  final StreamUnifiedSearchChannelTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final model = channelState.channel;

    VoidCallback? onItemTap;
    if (onTap case final onTap? when model != null) {
      onItemTap = () {
        final channel = StreamChat.of(context).client.channel(model.type, id: model.id);
        onTap(context, StreamUnifiedSearchChannelTapDetails(channel: channel));
      };
    }

    return StreamUnifiedSearchChannelItem(
      channelState: channelState,
      query: query,
      onTap: onItemTap,
    );
  }
}

class _MessageResult extends StatelessWidget {
  const _MessageResult({
    required this.result,
    required this.query,
    this.onTap,
  });

  final GetMessageResponse result;
  final String query;
  final StreamUnifiedSearchMessageTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final message = result.message;
    final model = result.channel;

    VoidCallback? onItemTap;
    if (onTap case final onTap? when model != null) {
      onItemTap = () {
        final channel = StreamChat.of(context).client.channel(model.type, id: model.id);
        onTap(context, StreamUnifiedSearchMessageTapDetails(channel: channel, message: message));
      };
    }

    return StreamUnifiedSearchMessageItem(
      message: message,
      channel: model,
      query: query,
      onTap: onItemTap,
    );
  }
}
