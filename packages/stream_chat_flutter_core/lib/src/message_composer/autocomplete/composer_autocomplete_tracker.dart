import 'dart:async';

import 'package:flutter/foundation.dart' show ValueNotifier;
import 'package:flutter/services.dart' show TextEditingValue;
import 'package:meta/meta.dart';
import 'package:rate_limiter/rate_limiter.dart';

import '../../paged_value_notifier.dart' show DisposeAwareValueNotifier;
import '../stream_message_composer_config.dart';
import '../stream_message_composer_controller.dart';
import 'stream_autocomplete_query.dart';
import 'stream_autocomplete_trigger.dart';
import 'stream_autocomplete_value.dart';

/// Tracks the autocomplete trigger typed at the cursor of [controller].
///
/// Moving the cursor alone never opens a query or changes its text; it only
/// moves the same query or closes it. After [dismiss], suggestions stay closed
/// until the text changes.
@internal
class ComposerAutocompleteTracker extends ValueNotifier<StreamAutocompleteValue<Object>?>
    with DisposeAwareValueNotifier {
  /// Creates a tracker that searches [triggers] through [controller].
  ///
  /// It uses [StreamMessageComposerConfig.defaultAutocompleteTriggers] when
  /// [triggers] is `null`, and keeps a fixed snapshot of them for its lifetime.
  ComposerAutocompleteTracker({
    required this.controller,
    List<StreamAutocompleteTrigger>? triggers,
  }) : _triggers = List.unmodifiable(triggers ?? StreamMessageComposerConfig.defaultAutocompleteTriggers),
       _lastText = controller.textEditingController.text,
       super(null) {
    controller.textEditingController.addListener(_update);
  }

  /// The composer whose text field is tracked.
  final StreamMessageComposerController controller;

  final List<StreamAutocompleteTrigger> _triggers;

  // The text as of the last change, to tell a cursor move from an edit.
  String _lastText;

  ComposerAutocompleteSession<Object>? _session;

  void _update() {
    if (disposed) return;
    final textValue = controller.textEditingController.value;
    final edited = textValue.text != _lastText;
    _lastText = textValue.text;

    final found = _find(textValue);
    if (found == null) return _close();
    final (trigger, query) = found;

    final current = _session;
    if (current != null && current.trigger == trigger) {
      if (current.query.text == query.text) return current.moveTo(query);
      if (edited) return current.change(query);
      return _close();
    }
    if (!edited) return _close();

    current?.close();
    final session = trigger.createSession(this);
    _session = session;
    session.open(query);
  }

  (StreamAutocompleteTrigger, StreamAutocompleteQuery)? _find(TextEditingValue textValue) {
    for (final trigger in _triggers) {
      if (trigger.match(textValue) case final query?) return (trigger, query);
    }
    return null;
  }

  /// Replaces the open query with [text], and closes the suggestions.
  ///
  /// A space is added after [text] unless one is already there, and the
  /// cursor moves after it. If [keepTrigger] is false, the trigger character
  /// is replaced too. Does nothing when no query is open or [text] is empty.
  void accept(String text, {bool keepTrigger = true}) {
    if (disposed) return;
    final current = value;
    if (current == null || text.isEmpty) return;

    final field = controller.textEditingController;
    final range = current.query.range;
    final written = field.text;
    final triggerLength = keepTrigger ? 0 : current.trigger.character.length;
    final start = range.start - triggerLength;
    final end = range.end;

    final spaceFollows = written.substring(end).startsWith(' ');
    final inserted = spaceFollows ? text : '$text ';
    final cursor = start + inserted.length + (spaceFollows ? 1 : 0);

    final accepted = TextEditingValue(
      text: written.replaceRange(start, end, inserted),
      selection: .collapsed(offset: cursor),
    );
    // Close the old session without notifying until the accepted text is set.
    // Mark that text as seen, so the text field's update doesn't start a
    // search.
    _session?.close();
    _session = null;
    _lastText = accepted.text;
    field.value = accepted;
    // A text listener may have disposed the composer or opened another query.
    if (!disposed && _session == null) value = null;
  }

  /// Marks [text] as seen, so the composer setting it doesn't open
  /// suggestions.
  ///
  /// The text field's update with [text] then counts as a cursor move.
  void ignoreText(String text) {
    if (disposed) return;
    _lastText = text;
  }

  /// Closes the suggestions until the text changes.
  ///
  /// Moving the cursor alone doesn't reopen them.
  void dismiss() {
    if (disposed) return;
    // Marks the current text as seen, so a dismissal from a text listener that
    // runs before this one isn't undone by its update.
    _lastText = controller.textEditingController.text;
    _close();
  }

  /// Searches the open query again right away, keeping its options and
  /// clearing the error.
  void refresh() {
    if (disposed) return;
    _session?.refresh();
  }

  void _close() {
    _session?.close();
    _session = null;
    value = null;
  }

  @override
  void dispose() {
    controller.textEditingController.removeListener(_update);
    _session?.close();
    super.dispose();
  }
}

/// One active interaction with [trigger], including changes to its query.
///
/// The first query after a pause is searched right away; later ones wait
/// until typing pauses for the trigger's debounce. Only the result of the
/// latest search is applied, and none after the session is closed.
@internal
final class ComposerAutocompleteSession<T extends Object> {
  /// Creates a session of [trigger] in the given tracker.
  ComposerAutocompleteSession(this._tracker, this.trigger);

  final ComposerAutocompleteTracker _tracker;

  /// The trigger whose query this session searches.
  final StreamAutocompleteTrigger<T> trigger;

  late StreamAutocompleteValue<T> _value;

  /// The query being shown.
  StreamAutocompleteQuery get query => _value.query;

  late final _debouncedSearch = debounce(
    _searchCurrentQuery,
    trigger.debounce,
    leading: true,
    trailing: true,
  );

  // Bumped as soon as a query changes or refreshes, before notifying listeners
  // or waiting for debounce, so earlier results can no longer apply.
  var _generation = 0;
  var _closed = false;

  /// Shows [query] and searches it right away.
  void open(StreamAutocompleteQuery query) {
    final initial = StreamAutocompleteValue(
      trigger: trigger,
      query: query,
      isLoading: true,
    );
    if (_publish(initial)) _debouncedSearch();
  }

  /// Moves the shown query to the position of [query], keeping the options
  /// found.
  void moveTo(StreamAutocompleteQuery query) {
    if (_value.query == query) return;
    _publish(_value.copyWith(query: query));
  }

  /// Shows [query], typed in place of the previous one, and searches it.
  void change(StreamAutocompleteQuery query) {
    _generation += 1;
    final changed = _value.copyWith(query: query, isLoading: true, error: null);
    if (_publish(changed)) _debouncedSearch();
  }

  /// Searches the shown query again right away, keeping the options and
  /// clearing the error.
  void refresh() {
    _debouncedSearch.cancel();
    _generation += 1;
    final loading = _value.copyWith(isLoading: true, error: null);
    if (_publish(loading)) _search(query).ignore();
  }

  /// Ends the session for good, dropping any pending search.
  void close() {
    _closed = true;
    _debouncedSearch.cancel();
  }

  void _searchCurrentQuery() {
    if (!_closed) _search(query).ignore();
  }

  Future<void> _search(StreamAutocompleteQuery query) async {
    final generation = _generation;

    // Publishes the search result, unless another search started in the
    // meantime.
    void apply(List<T> options, Object? error) {
      if (generation != _generation) return;
      _publish(_value.copyWith(options: options, isLoading: false, error: error));
    }

    final List<T> options;
    try {
      options = await trigger.search(query, _tracker.controller);
    } catch (error) {
      return apply(const [], error);
    }
    apply(options, null);
  }

  // False if a listener closed the session, changed its query, or refreshed
  // while the value was being published.
  bool _publish(StreamAutocompleteValue<T> value) {
    if (_closed) return false;
    final generation = _generation;
    _value = value;
    _tracker.value = value;
    return !_closed && generation == _generation;
  }
}
