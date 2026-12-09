import 'package:freezed_annotation/freezed_annotation.dart';

part 'poll_option.freezed.dart';

/// One of the choices a poll offers to vote on.
@freezed
class PollOption with _$PollOption {
  /// Creates a new [PollOption].
  ///
  /// An option that is about to be added to a poll has no [id] yet; one is
  /// assigned when the poll or the option is created.
  const PollOption({
    this.id,
    required this.text,
    this.textI18n,
    this.custom = const {},
  });

  /// The unique identifier of this option, or null before it is created.
  @override
  final String? id;

  /// The text shown for this option.
  @override
  final String text;

  /// The translations of [text], keyed as `<language>_text`, plus the
  /// `language` [text] was written in.
  ///
  /// Filled in by the server when the poll is sent to a channel with
  /// automatic translation enabled.
  @override
  final Map<String, String>? textI18n;

  /// Custom data attached to this option.
  @override
  final Map<String, Object?> custom;
}
