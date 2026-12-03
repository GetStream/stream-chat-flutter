import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_chat/stream_chat.dart';

import '../message_composer/message_composer_value.dart';
import 'stream_message_composer_autocomplete_source.dart';

part 'stream_command_autocomplete_source.freezed.dart';

/// An option to run a slash command.
@freezed
final class CommandOption extends StreamMessageComposerAutocompleteOption with _$CommandOption {
  /// Creates an option to run [command].
  const CommandOption(
    this.command, {
    this.blockedReason,
  });

  /// The command offered.
  @override
  final Command command;

  /// Why [command] cannot be used right now, if it cannot.
  ///
  /// Offered so a list can show the command as unavailable rather than
  /// leave it out.
  @override
  final CommandBlockedReason? blockedReason;
}

/// The source of the channel's commands.
///
/// In the SDK's composer they are typed after `/` at the start of the message.
///
/// A command that cannot be used right now, such as any command while
/// editing, is offered with its [CommandOption.blockedReason].
base class StreamCommandAutocompleteSource extends StreamMessageComposerAutocompleteSource {
  /// Creates the command source.
  const StreamCommandAutocompleteSource();

  @override
  Future<List<StreamMessageComposerAutocompleteOption>> search(
    StreamMessageComposerAutocompleteQuery query,
  ) async {
    final channel = query.channel;
    if (channel.state == null) return const [];
    final normalized = query.text.toLowerCase();
    return [
      for (final command in channel.config?.commands ?? const <Command>[])
        if (command.name.toLowerCase().contains(normalized))
          CommandOption(
            command,
            blockedReason: query.value.commandBlockedReason(command),
          ),
    ];
  }
}
