import 'package:flutter/material.dart';

import '../../../stream_chat_flutter.dart';
import '../view/unified_search_highlighted_text.dart';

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
    required String query,
    VoidCallback? onTap,
  }) : props = .new(user: user, query: query, onTap: onTap);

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
    required this.query,
    this.onTap,
  });

  /// The user that matched.
  final User user;

  /// The searched text, whose words the default row highlights.
  final String query;

  /// Called when the row is tapped, or null when it cannot be picked.
  final VoidCallback? onTap;

  /// Creates a copy with the given fields replaced.
  StreamUnifiedSearchUserItemProps copyWith({
    User? user,
    String? query,
    VoidCallback? onTap,
  }) {
    return StreamUnifiedSearchUserItemProps(
      user: user ?? this.user,
      query: query ?? this.query,
      onTap: onTap ?? this.onTap,
    );
  }
}

/// The default row for a user that matched a unified search.
///
/// Shows the user's avatar and name, and their `username` from
/// [User.extraData], or their ID when they have none. Words that match
/// [StreamUnifiedSearchUserItemProps.query] are highlighted.
class DefaultStreamUnifiedSearchUserItem extends StatelessWidget {
  /// Creates the default row for [props].
  const DefaultStreamUnifiedSearchUserItem({super.key, required this.props});

  /// The properties of the row.
  final StreamUnifiedSearchUserItemProps props;

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;
    final colorScheme = context.streamColorScheme;

    final user = props.user;
    final username = user.extraData['username'].safeCast<String>() ?? user.id;
    final enabled = props.onTap != null;

    return Padding(
      padding: .symmetric(horizontal: spacing.xxs),
      child: StreamListTile(
        leading: StreamUserAvatar(user: user, size: .md, showOnlineIndicator: false),
        title: UnifiedSearchHighlightedText(user.name, query: props.query),
        subtitle: UnifiedSearchHighlightedText(
          '@$username',
          query: props.query,
          matchStyle: enabled ? TextStyle(color: colorScheme.textPrimary) : null,
        ),
        onTap: props.onTap,
        enabled: enabled,
      ),
    );
  }
}
