// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'poll_vote_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PollVoteResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as PollVoteResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PollVoteResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.poll, _this.poll) || other.poll == _this.poll) &&
            (identical(other.vote, _this.vote) || other.vote == _this.vote));
  }

  @override
  int get hashCode {
    final _this = this as PollVoteResponse;
    return Object.hash(runtimeType, _this.duration, _this.poll, _this.vote);
  }

  @override
  String toString() {
    final _this = this as PollVoteResponse;
    return 'PollVoteResponse(duration: ${_this.duration}, poll: ${_this.poll}, vote: ${_this.vote})';
  }
}
