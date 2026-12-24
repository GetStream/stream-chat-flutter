import 'package:flutter/material.dart';

import '../../../stream_chat_flutter.dart';
import '../view/unified_search_highlighted_text.dart';

/// A row for a user that matched a unified search.
///
/// Draws a [DefaultStreamUnifiedSearchUserItem], unless a builder for
/// [StreamUnifiedSearchUserItemProps] is registered with
/// [streamChatComponentBuilders].
///
/// ```dart
/// StreamUnifiedSearchUserItem(
///   user: user,
///   query: 'mateo',
///   onTap: () => openProfile(user),
/// )
/// ```
///
/// See also:
///
///  * [StreamUnifiedSearchUserItemProps], which holds the data it draws.
///  * [DefaultStreamUnifiedSearchUserItem], which is drawn by default.
///  * [StreamUnifiedSearchView], which shows this row.
class StreamUnifiedSearchUserItem extends StatelessWidget {
  /// Creates a row for [user].
  StreamUnifiedSearchUserItem({
    super.key,
    required User user,
    required String query,
    VoidCallback? onTap,
  }) : props = .new(user: user, query: query, onTap: onTap);

  /// Creates a row from pre-built [props].
  const StreamUnifiedSearchUserItem.fromProps({
    super.key,
    required this.props,
  });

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

  /// Called when the row is tapped, or null when it is disabled.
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
/// Shows the user's avatar, name and ID. Words that match
/// [StreamUnifiedSearchUserItemProps.query] are highlighted.
class DefaultStreamUnifiedSearchUserItem extends StatelessWidget {
  /// Creates the default row for [props].
  const DefaultStreamUnifiedSearchUserItem({
    super.key,
    required this.props,
  });

  /// The properties of the row.
  final StreamUnifiedSearchUserItemProps props;

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;

    final user = props.user;
    final enabled = props.onTap != null;

    return Padding(
      padding: .symmetric(horizontal: spacing.xxs),
      child: StreamListTile(
        leading: StreamUserAvatar(user: user, size: .md),
        title: UnifiedSearchHighlightedText(user.name, query: props.query, enabled: enabled),
        subtitle: UnifiedSearchHighlightedText('@${user.id}', query: props.query, enabled: enabled),
        onTap: props.onTap,
        enabled: enabled,
      ),
    );
  }
}
