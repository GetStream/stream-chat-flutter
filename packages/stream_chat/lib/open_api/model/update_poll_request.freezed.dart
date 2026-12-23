// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_poll_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdatePollRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as UpdatePollRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdatePollRequest &&
            (identical(other.allowAnswers, _this.allowAnswers) || other.allowAnswers == _this.allowAnswers) &&
            (identical(
                  other.allowUserSuggestedOptions,
                  _this.allowUserSuggestedOptions,
                ) ||
                other.allowUserSuggestedOptions == _this.allowUserSuggestedOptions) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.description, _this.description) || other.description == _this.description) &&
            (identical(other.enforceUniqueVote, _this.enforceUniqueVote) ||
                other.enforceUniqueVote == _this.enforceUniqueVote) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.isClosed, _this.isClosed) || other.isClosed == _this.isClosed) &&
            (identical(other.maxVotesAllowed, _this.maxVotesAllowed) ||
                other.maxVotesAllowed == _this.maxVotesAllowed) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            const DeepCollectionEquality().equals(
              other.options,
              _this.options,
            ) &&
            (identical(other.votingVisibility, _this.votingVisibility) ||
                other.votingVisibility == _this.votingVisibility));
  }

  @override
  int get hashCode {
    final _this = this as UpdatePollRequest;
    return Object.hash(
      runtimeType,
      _this.allowAnswers,
      _this.allowUserSuggestedOptions,
      const DeepCollectionEquality().hash(_this.custom),
      _this.description,
      _this.enforceUniqueVote,
      _this.id,
      _this.isClosed,
      _this.maxVotesAllowed,
      _this.name,
      const DeepCollectionEquality().hash(_this.options),
      _this.votingVisibility,
    );
  }

  @override
  String toString() {
    final _this = this as UpdatePollRequest;
    return 'UpdatePollRequest(allowAnswers: ${_this.allowAnswers}, allowUserSuggestedOptions: ${_this.allowUserSuggestedOptions}, custom: ${_this.custom}, description: ${_this.description}, enforceUniqueVote: ${_this.enforceUniqueVote}, id: ${_this.id}, isClosed: ${_this.isClosed}, maxVotesAllowed: ${_this.maxVotesAllowed}, name: ${_this.name}, options: ${_this.options}, votingVisibility: ${_this.votingVisibility})';
  }
}
