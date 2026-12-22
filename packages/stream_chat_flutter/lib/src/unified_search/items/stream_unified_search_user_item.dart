import 'package:flutter/material.dart';

import '../../../stream_chat_flutter.dart';

/// A row for a user that matched a unified search.
///
/// Draws a [DefaultStreamUnifiedSearchUserItem], unless a builder for
/// [StreamUnifiedSearchUserItemProps] is registered with
/// [streamChatComponentBuilders].
///
/// See also:
///
///  * [StreamUnifiedSearchUserItemProps], the data the row draws.
///  * [DefaultStreamUnifiedSearchUserItem], the row drawn by default.
///  * [StreamUnifiedSearchView], which shows it.
class StreamUnifiedSearchUserItem extends StatelessWidget {
  /// Creates a row for [user].
  StreamUnifiedSearchUserItem({
    super.key,
    required User user,
    VoidCallback? onTap,
  }) : props = .new(user: user, onTap: onTap);

  /// Creates a row from pre-built [props].
  const StreamUnifiedSearchUserItem.fromProps({super.key, required this.props});

  /// The properties of the row.
  final StreamUnifiedSearchUserItemProps props;

  @override
  Widget build(BuildContext context) {
    final builder = context.chatComponentBuilder<StreamUnifiedSearchUserItemProps>();
    return builder?.call(context, props) ?? DefaultStreamUnifiedSearchUserItem(props: props);
  }
}

/// The properties of a [StreamUnifiedSearchUserItem].
@immutable
final class StreamUnifiedSearchUserItemProps {
  /// Creates the properties of a user row.
  const StreamUnifiedSearchUserItemProps({
    required this.user,
    this.onTap,
  });

  /// The user that matched.
  final User user;

  /// Called when the row is tapped, or null when it cannot be picked.
  final VoidCallback? onTap;

  /// Creates a copy with the given fields replaced.
  StreamUnifiedSearchUserItemProps copyWith({
    User? user,
    VoidCallback? onTap,
  }) {
    return StreamUnifiedSearchUserItemProps(
      user: user ?? this.user,
      onTap: onTap ?? this.onTap,
    );
  }
}

/// The default row for a user that matched a unified search.
///
/// Shows the user's avatar and name, and their `username` from
/// [User.extraData], or their ID when they have none.
class DefaultStreamUnifiedSearchUserItem extends StatelessWidget {
  /// Creates the default row for [props].
  const DefaultStreamUnifiedSearchUserItem({super.key, required this.props});

  /// The properties of the row.
  final StreamUnifiedSearchUserItemProps props;

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;

    final user = props.user;
    final username = user.extraData['username'].safeCast<String>() ?? user.id;

    return Padding(
      padding: .symmetric(horizontal: spacing.xxs),
      child: StreamListTile(
        leading: StreamUserAvatar(user: user, size: .md, showOnlineIndicator: false),
        title: Text(user.name, maxLines: 1, overflow: .ellipsis),
        subtitle: Text('@$username', maxLines: 1, overflow: .ellipsis),
        onTap: props.onTap,
        enabled: props.onTap != null,
      ),
    );
  }
}
