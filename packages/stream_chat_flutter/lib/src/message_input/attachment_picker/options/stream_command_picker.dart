import 'package:material_ui/material_ui.dart';
import 'package:meta/meta.dart';

import '../../../../stream_chat_flutter.dart';
import 'stream_command_icon.dart';

/// Signature for deciding whether a [Command] can be used.
///
/// Returns `null` when the command can be used, or the [CommandBlockedReason]
/// otherwise.
@internal
typedef CommandValidator = CommandBlockedReason? Function(Command command);

/// Widget shown in the attachment picker for browsing and selecting commands.
class StreamCommandPicker extends StatelessWidget {
  /// Creates a [StreamCommandPicker] widget.
  const StreamCommandPicker({
    super.key,
    required this.commands,
    this.onCommandSelected,
    this.commandValidator,
  });

  /// The commands this picker lists, in order.
  final List<Command> commands;

  /// Resolves whether a command is available in the current composer state.
  ///
  /// Returns `null` when the command is enabled and selectable. A non-null
  /// [CommandBlockedReason] marks the row as dimmed; the row is still
  /// tappable so [onCommandSelected] can decide what to do.
  ///
  /// When `null`, all commands are treated as enabled.
  final CommandValidator? commandValidator;

  /// Called when the user taps a command row.
  ///
  /// Fires for every row, including ones [commandValidator] flagged as
  /// disabled. Re-run the validator inside the callback to branch on
  /// availability (e.g. activate the command vs. surface a snackbar
  /// explaining why it can't be activated).
  final ValueSetter<Command>? onCommandSelected;

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;

    final textTheme = context.streamTextTheme;
    final colorScheme = context.streamColorScheme;

    return OptionDrawer(
      margin: EdgeInsets.zero,
      child: Column(
        spacing: spacing.md,
        crossAxisAlignment: .start,
        children: [
          Padding(
            padding: .symmetric(horizontal: spacing.md),
            child: Text(context.translations.instantCommandsLabel, style: textTheme.headingSm),
          ),
          Expanded(
            child: ListView.builder(
              padding: .symmetric(horizontal: spacing.xxs, vertical: spacing.xxxs),
              itemCount: commands.length,
              itemBuilder: (context, index) {
                final command = commands[index];
                final reason = commandValidator?.call(command);
                final tile = InkWell(
                  onTap: onCommandSelected == null ? null : () => onCommandSelected!(command),
                  child: Padding(
                    padding: .symmetric(horizontal: spacing.sm, vertical: spacing.xs),
                    child: Row(
                      spacing: spacing.sm,
                      children: [
                        StreamCommandIcon(command: command),
                        Text(
                          command.name.sentenceCase,
                          style: textTheme.bodyEmphasis.copyWith(color: colorScheme.textPrimary),
                        ),
                        Expanded(
                          child: Text(
                            '/${command.name} ${command.args}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodyDefault.copyWith(color: colorScheme.textTertiary),
                          ),
                        ),
                      ],
                    ),
                  ),
                );

                if (reason == null) return tile;
                return Opacity(opacity: 0.38, child: tile);
              },
            ),
          ),
        ],
      ),
    );
  }
}
