import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_chat/stream_chat.dart';

import '../message_composer/message_composer_value.dart';
import 'stream_command_autocomplete_source.dart';
import 'stream_mention_autocomplete_source.dart';

part 'stream_message_composer_autocomplete_source.freezed.dart';

/// A source of options for what was typed after a trigger.
///
/// A trigger is text such as `@`.
///
/// It finds options for what was typed. Whatever shows the list, such as a
/// custom composer, decides where a query starts, finds it at the cursor,
/// calls [search], and handles the option picked.
///
/// See also:
///
///  * [StreamMentionAutocompleteSource] and [StreamCommandAutocompleteSource],
///    the built-in sources.
abstract base class StreamMessageComposerAutocompleteSource {
  /// Creates an autocomplete source.
  const StreamMessageComposerAutocompleteSource();

  /// The options for [query], best first.
  ///
  /// Works on a channel that has not been created yet.
  Future<List<StreamMessageComposerAutocompleteOption>> search(
    StreamMessageComposerAutocompleteQuery query,
  );
}

/// What a [StreamMessageComposerAutocompleteSource] searches with.
@freezed
final class StreamMessageComposerAutocompleteQuery with _$StreamMessageComposerAutocompleteQuery {
  /// Creates a query for [text] in [channel], for the message [value].
  const StreamMessageComposerAutocompleteQuery({
    required this.text,
    required this.channel,
    required this.value,
  });

  /// The text typed after the trigger.
  @override
  final String text;

  /// The channel the message is written to.
  @override
  final Channel channel;

  /// The message being written.
  @override
  final MessageComposerValue value;
}

/// An option offered for the word being typed, such as someone to mention.
///
/// The built-in sources offer [MentionOption] and [CommandOption].
/// An app's own source offers kinds of its own by extending this class, so a
/// `switch` over one needs a default case.
///
/// See also:
///
///  * [StreamMessageComposerAutocompleteSource], which finds them.
abstract base class StreamMessageComposerAutocompleteOption {
  /// Creates an option.
  const StreamMessageComposerAutocompleteOption();
}
