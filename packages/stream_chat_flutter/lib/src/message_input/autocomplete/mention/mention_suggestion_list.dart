import 'package:flutter/widgets.dart';

import '../../../../stream_chat_flutter.dart';
import '../../../misc/empty_widget.dart';

/// The list of the mentions suggested after `@`.
///
/// Each row is a [StreamMentionItem], so a `mentionItem` registered through
/// [streamChatComponentBuilders] changes every row. An [itemBuilder] replaces
/// the rows of this list only; it gets the same props as a `mentionItem`.
///
/// See also:
///
///  * [DefaultStreamAutocompleteView], which shows this list for mentions.
///  * [StreamAutocompleteOptions], which is the card the rows show in.
///  * [StreamCommandSuggestionList], which lists the commands suggested after
///    `/`.
class StreamMentionSuggestionList extends StatelessWidget {
  /// Creates a list of the mentions in [suggestions], selected by [onSelect].
  const StreamMentionSuggestionList({
    super.key,
    required this.suggestions,
    this.onSelect,
    this.itemBuilder,
    this.style = AutocompleteOptionsStyle.fixed,
  });

  /// The mentions to list.
  final StreamAutocompleteValue<StreamMention> suggestions;

  /// Called with the mention selected in this list.
  ///
  /// When `null`, the mentions can't be selected.
  final ValueSetter<StreamMention>? onSelect;

  /// Builds the row of each mention.
  ///
  /// When `null`, each row is a [StreamMentionItem].
  final StreamComponentBuilder<StreamMentionItemProps>? itemBuilder;

  /// The style of this list's card.
  ///
  /// Defaults to [AutocompleteOptionsStyle.fixed].
  final AutocompleteOptionsStyle style;

  @override
  Widget build(BuildContext context) {
    if (!suggestions.hasOptions) return const Empty();

    final borderColor = context.streamColorScheme.borderDefault;
    final (:elevation, :margin, :shape) = style.resolve(borderColor);

    return StreamAutocompleteOptions<StreamMention>(
      options: suggestions.options,
      maxHeight: 176,
      elevation: elevation,
      margin: margin,
      shape: shape,
      optionBuilder: (context, mention) {
        final onSelect = this.onSelect;
        final props = StreamMentionItemProps(
          mention: mention,
          onTap: onSelect == null ? null : () => onSelect(mention),
        );
        if (itemBuilder case final itemBuilder?) return itemBuilder(context, props);
        return StreamMentionItem.fromProps(props: props);
      },
    );
  }
}
