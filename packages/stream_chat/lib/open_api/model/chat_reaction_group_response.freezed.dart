// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_reaction_group_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatReactionGroupResponse {
  int get count;
  DateTime get firstReactionAt;
  DateTime get lastReactionAt;
  List<ChatReactionGroupUserResponse> get latestReactionsBy;
  int get sumScores;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatReactionGroupResponse &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.firstReactionAt, firstReactionAt) || other.firstReactionAt == firstReactionAt) &&
            (identical(other.lastReactionAt, lastReactionAt) || other.lastReactionAt == lastReactionAt) &&
            const DeepCollectionEquality().equals(
              other.latestReactionsBy,
              latestReactionsBy,
            ) &&
            (identical(other.sumScores, sumScores) || other.sumScores == sumScores));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    count,
    firstReactionAt,
    lastReactionAt,
    const DeepCollectionEquality().hash(latestReactionsBy),
    sumScores,
  );

  @override
  String toString() {
    return 'ChatReactionGroupResponse(count: $count, firstReactionAt: $firstReactionAt, lastReactionAt: $lastReactionAt, latestReactionsBy: $latestReactionsBy, sumScores: $sumScores)';
  }
}
