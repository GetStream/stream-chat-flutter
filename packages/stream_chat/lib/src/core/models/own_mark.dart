import 'package:freezed_annotation/freezed_annotation.dart';

import 'message_mark.dart';

part 'own_mark.freezed.dart';

/// A mark the current user put on another user's message.
@freezed
final class OwnMark with _$OwnMark {
  /// Creates a new [OwnMark].
  const OwnMark({
    required this.type,
    required this.createdAt,
  });

  /// The type of the mark.
  @override
  final MessageMarkType type;

  /// When the current user marked the message.
  @override
  final DateTime createdAt;
}
