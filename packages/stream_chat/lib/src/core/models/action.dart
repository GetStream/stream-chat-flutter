import 'package:freezed_annotation/freezed_annotation.dart';

part 'action.freezed.dart';

/// A choice offered with a message, such as sending, shuffling or cancelling
/// a giphy command.
@freezed
class Action with _$Action {
  /// Creates a new [Action].
  const Action({
    required this.name,
    this.style = 'default',
    required this.text,
    required this.type,
    this.value,
  });

  /// The name the action is submitted under.
  @override
  final String name;

  /// The style of the action, such as `primary` or `default`.
  @override
  final String style;

  /// The human-readable text of the action.
  @override
  final String text;

  /// The kind of control, such as `button`.
  @override
  final String type;

  /// The value the action submits, or null if it submits none.
  @override
  final String? value;
}
