// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'poll_vote_response_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PollVoteResponseData {
  @override
  bool operator ==(Object other) {
    final _this = this as PollVoteResponseData;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PollVoteResponseData &&
            (identical(other.answerText, _this.answerText) || other.answerText == _this.answerText) &&
            const DeepCollectionEquality().equals(
              other.answerTextI18n,
              _this.answerTextI18n,
            ) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.isAnswer, _this.isAnswer) || other.isAnswer == _this.isAnswer) &&
            (identical(other.optionId, _this.optionId) || other.optionId == _this.optionId) &&
            (identical(other.pollId, _this.pollId) || other.pollId == _this.pollId) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as PollVoteResponseData;
    return Object.hash(
      runtimeType,
      _this.answerText,
      const DeepCollectionEquality().hash(_this.answerTextI18n),
      _this.createdAt,
      _this.id,
      _this.isAnswer,
      _this.optionId,
      _this.pollId,
      _this.updatedAt,
      _this.user,
      _this.userId,
    );
  }

  @override
  String toString() {
    final _this = this as PollVoteResponseData;
    return 'PollVoteResponseData(answerText: ${_this.answerText}, answerTextI18n: ${_this.answerTextI18n}, createdAt: ${_this.createdAt}, id: ${_this.id}, isAnswer: ${_this.isAnswer}, optionId: ${_this.optionId}, pollId: ${_this.pollId}, updatedAt: ${_this.updatedAt}, user: ${_this.user}, userId: ${_this.userId})';
  }
}
