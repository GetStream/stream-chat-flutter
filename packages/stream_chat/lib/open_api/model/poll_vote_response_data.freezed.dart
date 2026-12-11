// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'poll_vote_response_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PollVoteResponseData {
  String? get answerText;
  Map<String, String>? get answerTextI18n;
  DateTime get createdAt;
  String get id;
  bool? get isAnswer;
  String get optionId;
  String get pollId;
  DateTime get updatedAt;
  UserResponse? get user;
  String? get userId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PollVoteResponseData &&
            (identical(other.answerText, answerText) || other.answerText == answerText) &&
            const DeepCollectionEquality().equals(
              other.answerTextI18n,
              answerTextI18n,
            ) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.isAnswer, isAnswer) || other.isAnswer == isAnswer) &&
            (identical(other.optionId, optionId) || other.optionId == optionId) &&
            (identical(other.pollId, pollId) || other.pollId == pollId) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    answerText,
    const DeepCollectionEquality().hash(answerTextI18n),
    createdAt,
    id,
    isAnswer,
    optionId,
    pollId,
    updatedAt,
    user,
    userId,
  );

  @override
  String toString() {
    return 'PollVoteResponseData(answerText: $answerText, answerTextI18n: $answerTextI18n, createdAt: $createdAt, id: $id, isAnswer: $isAnswer, optionId: $optionId, pollId: $pollId, updatedAt: $updatedAt, user: $user, userId: $userId)';
  }
}
