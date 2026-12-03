import 'package:flutter/material.dart';
import '../../../stream_chat_flutter.dart';

/// {@template showStreamPollCreatorSheet}
/// Displays an interactive bottom sheet that lets the user create a poll.
///
/// The sheet renders a [StreamSheetHeader] with a close action on the leading
/// side and a confirm action on the trailing side, followed by a
/// [StreamPollCreatorWidget] form for the question, options, and poll
/// configuration.
///
/// The future completes with the sanitized [Poll] when the user confirms the
/// creation, or `null` when the sheet is dismissed.
///
/// The [poll] and [config] parameters can be used to provide an initial poll
/// and a configuration to validate the poll. With [onCreate], the sheet stays
/// open until it completes, and closes only if it returns true.
/// {@endtemplate}
Future<T?> showStreamPollCreatorSheet<T>({
  required BuildContext context,
  Poll? poll,
  PollConfig? config,
  EdgeInsetsGeometry padding = const EdgeInsets.all(16),
  Future<bool> Function(Poll poll)? onCreate,
}) {
  return showStreamSheet<T>(
    context: context,
    builder: (_, scrollController) => StreamPollCreatorSheet(
      poll: poll,
      config: config,
      padding: padding,
      scrollController: scrollController,
      onCreate: onCreate,
    ),
  );
}

/// {@template streamPollCreatorSheet}
/// A bottom sheet that allows users to create a poll.
///
/// The sheet provides a form to create a poll with a question and multiple
/// options, alongside the standard poll configuration toggles (multiple
/// answers, anonymous voting, suggested options, comments).
///
/// Pops the enclosing route with the sanitized [Poll] when the user taps the
/// trailing confirm action. The action is disabled until the form passes
/// validation.
/// {@endtemplate}
class StreamPollCreatorSheet extends StatefulWidget {
  /// {@macro streamPollCreatorSheet}
  const StreamPollCreatorSheet({
    super.key,
    this.poll,
    this.config,
    this.padding = const EdgeInsets.all(16),
    this.scrollController,
    this.onCreate,
  });

  /// The initial poll to be used in the poll creator.
  final Poll? poll;

  /// The configuration used to validate the poll.
  final PollConfig? config;

  /// The padding around the poll creator form.
  final EdgeInsetsGeometry padding;

  /// Scroll controller attached to the bottom sheet's scrollable content.
  ///
  /// Typically provided by [DraggableScrollableSheet] so the sheet expands and
  /// collapses in response to the user's scroll gesture.
  final ScrollController? scrollController;

  /// Called with the poll when the user confirms it.
  ///
  /// Confirming is off until it completes. Returns whether the poll was sent,
  /// in which case the sheet closes; otherwise it stays open. Without it, the
  /// sheet closes with the poll at once.
  final Future<bool> Function(Poll poll)? onCreate;

  @override
  State<StreamPollCreatorSheet> createState() => _StreamPollCreatorSheetState();
}

class _StreamPollCreatorSheetState extends State<StreamPollCreatorSheet> {
  late final _controller = StreamPollController(
    poll: widget.poll,
    config: widget.config,
  );
  bool _creating = false;

  Future<void> _create() async {
    final poll = _controller.sanitizedPoll;
    final onCreate = widget.onCreate;
    if (onCreate == null) return Navigator.of(context).pop(poll);

    setState(() => _creating = true);
    final created = await onCreate(poll);
    if (!mounted) return;
    if (created) return Navigator.of(context).pop(poll);
    setState(() => _creating = false);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = StreamPollCreatorTheme.of(context);
    final a11y = context.translations.accessibility;

    return Column(
      mainAxisSize: .min,
      children: [
        StreamSheetHeader(
          style: theme.sheetHeaderStyle,
          title: Text(context.translations.createPollLabel()),
          trailing: ValueListenableBuilder(
            valueListenable: _controller,
            builder: (context, poll, child) {
              final isValid = _controller.validate();

              return StreamButton.icon(
                style: .primary,
                type: .solid,
                tooltip: a11y.savePollTooltip,
                icon: Icon(context.streamIcons.checkmark),
                onPressed: isValid && !_creating ? _create : null,
              );
            },
          ),
        ),
        Expanded(
          child: StreamPollCreatorWidget(
            controller: _controller,
            padding: widget.padding.resolve(Directionality.of(context)),
            scrollController: widget.scrollController,
          ),
        ),
      ],
    );
  }
}
