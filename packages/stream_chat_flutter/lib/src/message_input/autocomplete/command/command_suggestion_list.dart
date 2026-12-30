import 'package:material_ui/material_ui.dart';

import '../../../../stream_chat_flutter.dart';
import '../../../misc/empty_widget.dart';

/// The list of the commands suggested after `/`.
///
/// Each row is a [StreamCommandItem], so a `commandItem` registered through
/// [streamChatComponentBuilders] changes every row. An [itemBuilder] replaces
/// the rows of this list only; it gets the same props as a `commandItem`.
/// Consider dimming a command whose [StreamCommandOption.blockedReason] is
/// set, as [DefaultStreamCommandItem] does.
///
/// See also:
///
///  * [DefaultStreamAutocompleteView], which shows this list for commands.
///  * [StreamAutocompleteOptions], which is the card the rows show in.
///  * [StreamMentionSuggestionList], which lists the mentions suggested after
///    `@`.
class StreamCommandSuggestionList extends StatelessWidget {
  /// Creates a list of the commands in [suggestions], selected by [onSelect].
  const StreamCommandSuggestionList({
    super.key,
    required this.suggestions,
    this.onSelect,
    this.itemBuilder,
    this.style = AutocompleteOptionsStyle.fixed,
  });

  /// The commands to list.
  final StreamAutocompleteValue<StreamCommandOption> suggestions;

  /// Called with the command selected in this list.
  ///
  /// When `null`, the commands can't be selected.
  final ValueSetter<StreamCommandOption>? onSelect;

  /// Builds the row of each command.
  ///
  /// When `null`, each row is a [StreamCommandItem].
  final StreamComponentBuilder<StreamCommandItemProps>? itemBuilder;

  /// The style of this list's card.
  ///
  /// Defaults to [AutocompleteOptionsStyle.fixed].
  final AutocompleteOptionsStyle style;

  @override
  Widget build(BuildContext context) {
    if (!suggestions.hasOptions) return const Empty();

    final borderColor = context.streamColorScheme.borderDefault;
    final (:elevation, :margin, :shape) = style.resolve(borderColor);

    return StreamAutocompleteOptions<StreamCommandOption>(
      options: suggestions.options,
      maxHeight: 208,
      elevation: elevation,
      margin: margin,
      shape: shape,
      headerBuilder: _buildHeader,
      optionBuilder: (context, option) {
        final onSelect = this.onSelect;
        final props = StreamCommandItemProps(
          option: option,
          onTap: onSelect == null ? null : () => onSelect(option),
        );
        if (itemBuilder case final itemBuilder?) return itemBuilder(context, props);
        return StreamCommandItem.fromProps(props: props);
      },
    );
  }

  static Widget _buildHeader(BuildContext context) {
    final colorScheme = context.streamColorScheme;
    final textTheme = context.streamTextTheme;
    final spacing = context.streamSpacing;

    return Padding(
      padding: EdgeInsets.only(
        left: spacing.sm,
        right: spacing.sm,
        top: spacing.md,
        bottom: spacing.xs,
      ),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Text(
          context.translations.instantCommandsLabel,
          style: textTheme.headingXs.copyWith(color: colorScheme.textTertiary),
        ),
      ),
    );
  }
}
