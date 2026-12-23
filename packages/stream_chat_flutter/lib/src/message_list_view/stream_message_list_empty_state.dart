import 'package:material_ui/material_ui.dart';

import '../../stream_chat_flutter.dart';

/// A widget that is used to display the empty state of the message list.
///
/// Scrolls instead of overflowing when it has less room than it needs.
class StreamMessageListEmptyState extends StatelessWidget {
  /// Creates a new instance of the [StreamMessageListEmptyState].
  const StreamMessageListEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final content = Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            context.streamIcons.messageBubbleLarge,
            size: 32,
          ),
          SizedBox(height: context.streamSpacing.sm),
          Text(context.translations.sendMessageToStartConversationText),
        ],
      ),
    );

    return CustomScrollView(
      slivers: [SliverFillRemaining(hasScrollBody: false, child: content)],
    );
  }
}
