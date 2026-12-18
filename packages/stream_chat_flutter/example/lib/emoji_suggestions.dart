import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

/// An emoji, with the short name typed after `:` to find it.
class Emoji {
  /// Creates the emoji [char], found by [shortName].
  const Emoji(this.shortName, this.char);

  /// The name typed to find the emoji, such as `smile`.
  final String shortName;

  /// The emoji itself, such as 😄.
  final String char;

  /// The emoji this sample offers.
  static const List<Emoji> all = [
    Emoji('smile', '😄'),
    Emoji('heart', '❤️'),
    Emoji('fire', '🔥'),
    Emoji('thumbsup', '👍'),
    Emoji('tada', '🎉'),
    Emoji('rocket', '🚀'),
  ];
}

/// A `:` trigger suggesting the emoji whose short name holds what is typed.
///
/// Picking one replaces the `:` and the name, so `:smi` becomes `😄 `.
final class EmojiTrigger extends StreamAutocompleteTrigger<Emoji> {
  /// Creates the emoji trigger.
  const EmojiTrigger() : super(character: ':', onlyAfterSpace: true, minQueryLength: 2);

  @override
  List<Emoji> search(StreamAutocompleteQuery query, StreamMessageComposerController controller) {
    final normalizedQuery = query.text.toUpperCase();
    return [
      for (final emoji in Emoji.all)
        if (emoji.shortName.toUpperCase().contains(normalizedQuery)) emoji,
    ];
  }

  @override
  void select(Emoji option, StreamMessageComposerController controller) {
    controller.acceptSuggestion(option.char, keepTrigger: false);
  }
}

/// A list of the emoji suggestions, each shown as the emoji and its `:name:`.
class EmojiSuggestionList extends StatelessWidget {
  /// Creates a list of the emoji in [suggestions], picked through [onSelect].
  const EmojiSuggestionList({
    super.key,
    required this.suggestions,
    this.onSelect,
  });

  /// The emoji to list.
  final StreamAutocompleteValue<Emoji> suggestions;

  /// Called with the emoji picked in the list.
  ///
  /// When null, the emoji cannot be picked.
  final ValueSetter<Emoji>? onSelect;

  @override
  Widget build(BuildContext context) {
    if (!suggestions.hasOptions) return const SizedBox.shrink();

    final borderColor = context.streamColorScheme.borderDefault;
    final (:elevation, :margin, :shape) = AutocompleteOptionsStyle.fixed.resolve(borderColor);

    final onSelect = this.onSelect;
    return StreamAutocompleteOptions(
      options: suggestions.options,
      maxHeight: 176,
      elevation: elevation,
      margin: margin,
      shape: shape,
      optionBuilder: (context, emoji) => ListTile(
        dense: true,
        leading: Text(emoji.char, style: const TextStyle(fontSize: 20)),
        title: Text(':${emoji.shortName}:'),
        onTap: onSelect == null ? null : () => onSelect(emoji),
      ),
    );
  }
}
