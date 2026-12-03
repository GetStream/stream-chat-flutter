import 'package:flutter/material.dart';
import '../../../../stream_chat_flutter.dart';

/// Widget used to create a poll.
class StreamPollCreator extends StatelessWidget {
  /// Creates a [StreamPollCreator] widget.
  const StreamPollCreator({
    super.key,
    this.poll,
    this.config,
    this.onCreate,
    this.onPollCreated,
  });

  /// The initial poll to be used in the poll creator.
  final Poll? poll;

  /// The configuration used to validate the poll.
  final PollConfig? config;

  /// Called with the poll when the user confirms it.
  ///
  /// It works as [StreamPollCreatorSheet.onCreate] does.
  final Future<bool> Function(Poll poll)? onCreate;

  /// Callback called when a poll is created.
  final ValueSetter<Poll?>? onPollCreated;

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;
    final textTheme = context.streamTextTheme;
    final colorScheme = context.streamColorScheme;

    Future<void> _openCreatePollFlow() async {
      final result = await showStreamPollCreatorSheet(
        context: context,
        poll: poll,
        config: config,
        onCreate: onCreate,
      );

      return onPollCreated?.call(result);
    }

    final drawer = OptionDrawer(
      margin: .symmetric(horizontal: spacing.md),
      child: EndOfFrameCallbackWidget(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                size: 32,
                context.streamIcons.pollLarge,
                color: colorScheme.textTertiary,
              ),
              SizedBox(height: spacing.xs),
              Text(
                context.translations.createPollPromptLabel,
                style: textTheme.bodyDefault.copyWith(color: colorScheme.textSecondary),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: spacing.md),
              StreamButton(
                type: .outline,
                style: .secondary,
                onPressed: _openCreatePollFlow,
                child: Text(context.translations.createPollLabel()),
              ),
            ],
          ),
        ),
        onEndOfFrame: (_) => _openCreatePollFlow(),
      ),
    );

    return MergeSemantics(child: drawer);
  }
}
