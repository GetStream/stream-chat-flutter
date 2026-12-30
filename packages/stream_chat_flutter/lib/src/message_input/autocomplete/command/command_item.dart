import 'package:material_ui/material_ui.dart';

import '../../../../stream_chat_flutter.dart';
import '../../attachment_picker/options/stream_command_icon.dart';

/// A single command suggestion row.
///
/// A [StreamComponentBuilder] for [StreamCommandItemProps], registered
/// through [streamChatComponentBuilders], changes every row. Without one,
/// [DefaultStreamCommandItem] is used.
///
/// See also:
///
///  * [StreamCommandSuggestionList.itemBuilder], which replaces the rows of
///    one list of commands.
class StreamCommandItem extends StatelessWidget {
  /// Creates a row for `option`.
  StreamCommandItem({
    super.key,
    required StreamCommandOption option,
    VoidCallback? onTap,
  }) : props = StreamCommandItemProps(option: option, onTap: onTap);

  /// Creates a row from [props].
  const StreamCommandItem.fromProps({super.key, required this.props});

  /// The properties of this row.
  final StreamCommandItemProps props;

  @override
  Widget build(BuildContext context) {
    final builder = context.chatComponentBuilder<StreamCommandItemProps>();
    if (builder != null) return builder(context, props);
    return DefaultStreamCommandItem(props: props);
  }
}

/// Properties for a [StreamCommandItem].
class StreamCommandItemProps {
  /// Creates the props of a row showing [option].
  const StreamCommandItemProps({
    required this.option,
    this.onTap,
  });

  /// The suggested command, and the reason it can't be used, if any.
  final StreamCommandOption option;

  /// Called when the item is tapped.
  final VoidCallback? onTap;
}

/// The default row for a [StreamCommandItem].
///
/// Shows the command's icon, name and description, dimmed while
/// [StreamCommandOption.blockedReason] is set.
class DefaultStreamCommandItem extends StatelessWidget {
  /// Creates the default row from [props].
  const DefaultStreamCommandItem({super.key, required this.props});

  /// The properties of this row.
  final StreamCommandItemProps props;

  static const _blockedOpacity = 0.38;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.streamColorScheme;
    final textTheme = context.streamTextTheme;
    final spacing = context.streamSpacing;
    final option = props.option;
    final command = option.command;

    final tile = ListTile(
      dense: true,
      horizontalTitleGap: spacing.sm,
      leading: StreamCommandIcon(command: command),
      title: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(command.name.sentenceCase, style: textTheme.bodyDefault),
          SizedBox(height: spacing.xxs),
          Text(
            command.description,
            style: textTheme.captionDefault.copyWith(color: colorScheme.textTertiary),
          ),
        ],
      ),
      onTap: props.onTap,
    );

    if (option.blockedReason == null) return tile;
    return Opacity(opacity: _blockedOpacity, child: tile);
  }
}
