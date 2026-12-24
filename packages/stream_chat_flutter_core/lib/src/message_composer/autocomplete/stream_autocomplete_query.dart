import 'package:flutter/services.dart' show TextRange;
import 'package:freezed_annotation/freezed_annotation.dart';

part 'stream_autocomplete_query.freezed.dart';

/// The text being completed, and its range in the composer's text.
///
/// Both [text] and [range] exclude the trigger character. The range identifies
/// the text to replace, not the current selection in the text field.
@freezed
final class StreamAutocompleteQuery with _$StreamAutocompleteQuery {
  /// Creates a query for [text] at [range].
  const StreamAutocompleteQuery({
    required this.text,
    required this.range,
  });

  /// The text typed after the trigger character.
  final String text;

  /// Where [text] is in the composer's text, after the trigger character.
  final TextRange range;
}
