// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_reaction_group_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatReactionGroupResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ChatReactionGroupResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatReactionGroupResponse &&
            (identical(other.count, _this.count) || other.count == _this.count) &&
            (identical(other.firstReactionAt, _this.firstReactionAt) ||
                other.firstReactionAt == _this.firstReactionAt) &&
            (identical(other.lastReactionAt, _this.lastReactionAt) || other.lastReactionAt == _this.lastReactionAt) &&
            const DeepCollectionEquality().equals(
              other.latestReactionsBy,
              _this.latestReactionsBy,
            ) &&
            (identical(other.sumScores, _this.sumScores) || other.sumScores == _this.sumScores));
  }

  @override
  int get hashCode {
    final _this = this as ChatReactionGroupResponse;
    return Object.hash(
      runtimeType,
      _this.count,
      _this.firstReactionAt,
      _this.lastReactionAt,
      const DeepCollectionEquality().hash(_this.latestReactionsBy),
      _this.sumScores,
    );
  }

  @override
  String toString() {
    final _this = this as ChatReactionGroupResponse;
    return 'ChatReactionGroupResponse(count: ${_this.count}, firstReactionAt: ${_this.firstReactionAt}, lastReactionAt: ${_this.lastReactionAt}, latestReactionsBy: ${_this.latestReactionsBy}, sumScores: ${_this.sumScores})';
  }
}
