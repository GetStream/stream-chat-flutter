import 'package:flutter/widgets.dart';
import 'package:meta/meta.dart';

/// Gives content in the input's center slot a [link] to the whole input row.
///
/// Content that follows [link] with a [CompositedTransformFollower] aligns to
/// the row of leading, center and trailing slots instead of to its own slot.
@internal
class MessageComposerInputScope extends InheritedWidget {
  /// Creates a scope that links the center slot's content to the input row.
  const MessageComposerInputScope({
    super.key,
    required this.link,
    required super.child,
  });

  /// The link to the input's row of leading, center and trailing slots.
  final LayerLink link;

  /// The closest scope around [context], or null outside an input.
  static MessageComposerInputScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<MessageComposerInputScope>();
  }

  @override
  bool updateShouldNotify(MessageComposerInputScope oldWidget) => link != oldWidget.link;
}
