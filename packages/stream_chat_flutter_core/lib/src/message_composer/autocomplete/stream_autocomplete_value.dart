/// @docImport '../stream_message_composer_controller.dart';
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'stream_autocomplete_query.dart';
import 'stream_autocomplete_trigger.dart';

part 'stream_autocomplete_value.freezed.dart';

/// The suggestions found for a trigger typed in a composer.
///
/// It exists while a trigger is typed at the cursor and not dismissed. Its
/// [options] may be empty: while the first search runs, when nothing was
/// found, or when the search failed.
///
/// See also:
///
///  * [StreamMessageComposerController.suggestions], which holds the current
///    suggestions.
///  * [StreamAutocompleteTrigger], which searches for them.
@freezed
final class StreamAutocompleteValue<T extends Object> with _$StreamAutocompleteValue<T> {
  /// Creates the suggestions of [trigger] for [query].
  StreamAutocompleteValue({
    required this.trigger,
    required this.query,
    List<T> options = const [],
    this.isLoading = false,
    this.error,
  }) : options = List<T>.unmodifiable(options);

  /// The trigger whose character opened these suggestions.
  final StreamAutocompleteTrigger<T> trigger;

  /// The text typed after the trigger, which a selected option replaces.
  final StreamAutocompleteQuery query;

  /// The options found, best first.
  ///
  /// While [isLoading], they may be from a previous query and stay
  /// selectable. A failed search clears them.
  final List<T> options;

  /// Whether a search for [query] is running or waiting for the debounce.
  final bool isLoading;

  /// The error from the current query's search, or `null` if it didn't fail.
  ///
  /// Cleared when another search starts. When [isLoading] is false and this
  /// is `null`, the search succeeded, even if [options] is empty.
  final Object? error;

  /// Whether there are options to show.
  bool get hasOptions => options.isNotEmpty;
}
