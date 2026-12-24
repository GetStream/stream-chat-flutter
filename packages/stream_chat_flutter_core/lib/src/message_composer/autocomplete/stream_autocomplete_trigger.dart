/// @docImport '../stream_message_composer_config.dart';
/// @docImport 'triggers/stream_command_trigger.dart';
/// @docImport 'triggers/stream_mention_trigger.dart';
library;

import 'dart:async';

import 'package:flutter/services.dart' show TextEditingValue, TextRange;
import 'package:meta/meta.dart';

import '../stream_message_composer_controller.dart';
import 'composer_autocomplete_tracker.dart';
import 'stream_autocomplete_query.dart';
import 'stream_autocomplete_value.dart';

/// A source of suggestions for the text typed after [character].
///
/// Once added to [StreamMessageComposerConfig.autocompleteTriggers], its
/// [search] runs as the query is typed, and [select] applies the selected
/// option.
///
/// See also:
///
///  * [StreamMessageComposerController.suggestions], which follows the
///    trigger being typed.
///  * [StreamMentionTrigger], which suggests mentions after `@`.
///  * [StreamCommandTrigger], which suggests commands after `/`.
abstract base class StreamAutocompleteTrigger<T extends Object> {
  /// Creates a trigger that opens suggestions at [character].
  const StreamAutocompleteTrigger({
    required this.character,
    this.onlyAtStart = false,
    this.onlyAfterSpace = false,
    this.minQueryLength = 0,
    this.debounce = const Duration(milliseconds: 300),
  });

  /// The text typed to open suggestions, usually one character.
  final String character;

  /// Whether [character] opens suggestions only at the start of the text.
  ///
  /// Takes precedence over [onlyAfterSpace]. Defaults to false, so
  /// [character] opens suggestions anywhere, even mid-word.
  final bool onlyAtStart;

  /// Whether [character] opens suggestions only at the start of the text or
  /// after whitespace, including a new line.
  ///
  /// Defaults to false.
  final bool onlyAfterSpace;

  /// The minimum number of characters typed after [character] before
  /// suggestions open.
  final int minQueryLength;

  /// How long typing has to pause before the latest query is searched.
  ///
  /// The first query after a pause is searched right away, and later ones
  /// wait until typing pauses for this long. Defaults to 300 milliseconds.
  final Duration debounce;

  static final _whitespace = RegExp(r'\s');

  /// Returns the query being typed at the cursor of [value], or `null` if
  /// there is none.
  ///
  /// The query runs from the last [character] before the cursor up to the
  /// cursor, and contains no whitespace.
  /// There is no query when [value] has no cursor, or when [onlyAtStart],
  /// [onlyAfterSpace] or [minQueryLength] rule it out.
  ///
  /// Subclasses can override it for stricter rules, such as letters only.
  StreamAutocompleteQuery? match(TextEditingValue value) {
    if (!value.selection.isValid) return null;

    final text = value.text;
    final cursor = value.selection.baseOffset;

    final beforeCursor = text.substring(0, cursor);
    final triggerIndex = beforeCursor.lastIndexOf(character);
    if (triggerIndex == -1) return null;

    final atStart = triggerIndex == 0;
    if (onlyAtStart && !atStart) return null;

    final afterWhitespace = atStart || _whitespace.hasMatch(text[triggerIndex - 1]);
    if (onlyAfterSpace && !afterWhitespace) return null;

    final queryStart = triggerIndex + character.length;
    final query = text.substring(queryStart, cursor);
    if (query.contains(_whitespace)) return null;
    if (query.length < minQueryLength) return null;

    return StreamAutocompleteQuery(
      text: query,
      range: TextRange(start: queryStart, end: cursor),
    );
  }

  /// Returns the options for [query], best first, or an empty list when
  /// nothing matches.
  ///
  /// It only reads [controller]; [select] makes any changes. The controller
  /// can keep changing while the search runs, so a search that needs a
  /// consistent view reads it before its first await.
  ///
  /// If it throws, the suggestions stay open with
  /// [StreamAutocompleteValue.error].
  FutureOr<List<T>> search(
    StreamAutocompleteQuery query,
    StreamMessageComposerController controller,
  );

  /// Applies [option] when it is selected.
  ///
  /// It usually writes the option with
  /// [StreamMessageComposerController.acceptSuggestion], and records anything
  /// else the selection needs, such as the mentioned user.
  ///
  /// The suggestions close when the query is replaced or is no longer in the
  /// text, or when [StreamMessageComposerController.dismissSuggestions] is
  /// called; otherwise they stay open.
  void select(T option, StreamMessageComposerController controller);

  /// Creates a session for [tracker] whose options are of type [T].
  @internal
  @nonVirtual
  ComposerAutocompleteSession<T> createSession(ComposerAutocompleteTracker tracker) {
    return ComposerAutocompleteSession(tracker, this);
  }
}
