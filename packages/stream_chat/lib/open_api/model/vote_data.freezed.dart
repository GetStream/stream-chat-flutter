// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vote_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VoteData {
  @override
  bool operator ==(Object other) {
    final _this = this as VoteData;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VoteData &&
            (identical(other.answerText, _this.answerText) || other.answerText == _this.answerText) &&
            (identical(other.optionId, _this.optionId) || other.optionId == _this.optionId));
  }

  @override
  int get hashCode {
    final _this = this as VoteData;
    return Object.hash(runtimeType, _this.answerText, _this.optionId);
  }

  @override
  String toString() {
    final _this = this as VoteData;
    return 'VoteData(answerText: ${_this.answerText}, optionId: ${_this.optionId})';
  }
}
