/// @docImport 'stream_mention_trigger.dart';
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_chat/stream_chat.dart';

import '../../message_composer_value.dart';
import '../../stream_message_composer_controller.dart';
import '../stream_autocomplete_query.dart';
import '../stream_autocomplete_trigger.dart';

part 'stream_command_trigger.freezed.dart';

/// A command suggested after `/`.
@freezed
final class StreamCommandOption with _$StreamCommandOption {
  /// Creates an option for [command].
  const StreamCommandOption(
    this.command, {
    this.blockedReason,
  });

  /// The command suggested.
  final Command command;

  /// The reason [command] can't be used with the message being written, or
  /// `null` if it can.
  final CommandBlockedReason? blockedReason;
}

/// Suggests the channel's commands after `/` at the start of the message.
///
/// A command that can't be used with the message being written (such as any
/// command while a message is being edited) is still offered, with
/// [StreamCommandOption.blockedReason] giving the reason.
///
/// See also:
///
///  * [StreamMentionTrigger], which suggests mentions after `@`.
base class StreamCommandTrigger extends StreamAutocompleteTrigger<StreamCommandOption> {
  /// Creates the command trigger.
  const StreamCommandTrigger() : super(character: '/', onlyAtStart: true, debounce: Duration.zero);

  @override
  List<StreamCommandOption> search(
    StreamAutocompleteQuery query,
    StreamMessageComposerController controller,
  ) {
    final value = controller.value;
    final channel = controller.channel;
    if (channel.state == null) return const [];
    final text = query.text.toLowerCase();
    return [
      for (final command in channel.config?.commands ?? const [])
        if (command.name.toLowerCase().contains(text))
          StreamCommandOption(
            command,
            blockedReason: value.commandBlockedReason(command),
          ),
    ];
  }

  /// Sets the command for the message being written, and closes the
  /// suggestions.
  ///
  /// A command that can't be used with the message being written isn't set.
  @override
  void select(
    StreamCommandOption option,
    StreamMessageComposerController controller,
  ) {
    final reason = controller.setCommand(option.command);
    if (reason != null) controller.dismissSuggestions();
  }
}
