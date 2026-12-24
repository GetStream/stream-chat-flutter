import 'package:flutter/widgets.dart';

import '../../../stream_chat_flutter.dart';
import '../../misc/empty_widget.dart';

/// The suggestions a [StreamAutocomplete] shows next to its field.
///
/// An `autocompleteView` registered through [streamChatComponentBuilders]
/// replaces [DefaultStreamAutocompleteView] for every [StreamAutocomplete]
/// without a [StreamAutocomplete.autocompleteBuilder]. For the suggestions
/// it doesn't build, it can return a [DefaultStreamAutocompleteView]; a
/// [StreamAutocompleteView] there would call it again.
///
/// See also:
///
///  * [StreamAutocomplete.autocompleteBuilder], which builds the suggestions
///    of one field instead.
class StreamAutocompleteView extends StatelessWidget {
  /// Creates the suggestions view from [props].
  const StreamAutocompleteView.fromProps({
    super.key,
    required this.props,
  });

  /// The properties of this view.
  final StreamAutocompleteViewProps props;

  @override
  Widget build(BuildContext context) {
    final builder = context.chatComponentBuilder<StreamAutocompleteViewProps>();
    if (builder != null) return builder(context, props);
    return DefaultStreamAutocompleteView(props: props);
  }
}

/// Properties for a [StreamAutocompleteView].
class StreamAutocompleteViewProps {
  /// Creates the props for [suggestions], selected through [onSelect].
  const StreamAutocompleteViewProps({
    required this.suggestions,
    this.onSelect,
  });

  /// The suggestions to show, with their trigger, query and options.
  ///
  /// Its runtime type is the trigger's `StreamAutocompleteValue<T>`, so a
  /// `case StreamAutocompleteValue<Emoji> value` matches the suggestions of an
  /// emoji trigger, with typed options.
  final StreamAutocompleteValue<Object> suggestions;

  /// Called with the option selected in the suggestions.
  ///
  /// When `null`, the options can't be selected. It takes any option, so it can
  /// be passed as the `onSelect` of a typed list such as
  /// [StreamMentionSuggestionList].
  final ValueSetter<Object>? onSelect;
}

/// The default suggestions view for a [StreamAutocompleteView].
///
/// Shows mentions in a [StreamMentionSuggestionList] and commands in a
/// [StreamCommandSuggestionList]. Options of any other type fail an assertion
/// in debug builds and show nothing otherwise, so a custom trigger needs a case
/// of its own in [StreamAutocomplete.autocompleteBuilder] or `autocompleteView`
/// that falls back to this.
class DefaultStreamAutocompleteView extends StatelessWidget {
  /// Creates the default suggestions view from [props].
  const DefaultStreamAutocompleteView({
    super.key,
    required this.props,
  });

  /// The properties of this view.
  final StreamAutocompleteViewProps props;

  @override
  Widget build(BuildContext context) {
    final suggestions = props.suggestions;
    if (suggestions case StreamAutocompleteValue<StreamMention>()) {
      return StreamMentionSuggestionList(suggestions: suggestions, onSelect: props.onSelect);
    }
    if (suggestions case StreamAutocompleteValue<StreamCommandOption>()) {
      return StreamCommandSuggestionList(suggestions: suggestions, onSelect: props.onSelect);
    }

    return _buildUnmatched(suggestions);
  }

  Widget _buildUnmatched(StreamAutocompleteValue<Object> value) {
    assert(
      !value.hasOptions,
      'Nothing draws the suggestions of ${value.trigger.runtimeType} '
      '(${value.runtimeType}). Draw them in autocompleteBuilder with a case for '
      'StreamAutocompleteValue<YourOption>, and build the value with its '
      'option type.',
    );
    return const Empty();
  }
}
