// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'poll_response_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PollResponseData {
  @override
  bool operator ==(Object other) {
    final _this = this as PollResponseData;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PollResponseData &&
            (identical(other.allowAnswers, _this.allowAnswers) || other.allowAnswers == _this.allowAnswers) &&
            (identical(
                  other.allowUserSuggestedOptions,
                  _this.allowUserSuggestedOptions,
                ) ||
                other.allowUserSuggestedOptions == _this.allowUserSuggestedOptions) &&
            (identical(other.answersCount, _this.answersCount) || other.answersCount == _this.answersCount) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy) &&
            (identical(other.createdById, _this.createdById) || other.createdById == _this.createdById) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.description, _this.description) || other.description == _this.description) &&
            const DeepCollectionEquality().equals(
              other.descriptionI18n,
              _this.descriptionI18n,
            ) &&
            (identical(other.enforceUniqueVote, _this.enforceUniqueVote) ||
                other.enforceUniqueVote == _this.enforceUniqueVote) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.isClosed, _this.isClosed) || other.isClosed == _this.isClosed) &&
            const DeepCollectionEquality().equals(
              other.latestAnswers,
              _this.latestAnswers,
            ) &&
            const DeepCollectionEquality().equals(
              other.latestVotesByOption,
              _this.latestVotesByOption,
            ) &&
            (identical(other.maxVotesAllowed, _this.maxVotesAllowed) ||
                other.maxVotesAllowed == _this.maxVotesAllowed) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            const DeepCollectionEquality().equals(
              other.nameI18n,
              _this.nameI18n,
            ) &&
            const DeepCollectionEquality().equals(
              other.options,
              _this.options,
            ) &&
            const DeepCollectionEquality().equals(
              other.ownVotes,
              _this.ownVotes,
            ) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.voteCount, _this.voteCount) || other.voteCount == _this.voteCount) &&
            const DeepCollectionEquality().equals(
              other.voteCountsByOption,
              _this.voteCountsByOption,
            ) &&
            (identical(other.votingVisibility, _this.votingVisibility) ||
                other.votingVisibility == _this.votingVisibility));
  }

  @override
  int get hashCode {
    final _this = this as PollResponseData;
    return Object.hashAll([
      runtimeType,
      _this.allowAnswers,
      _this.allowUserSuggestedOptions,
      _this.answersCount,
      _this.createdAt,
      _this.createdBy,
      _this.createdById,
      const DeepCollectionEquality().hash(_this.custom),
      _this.description,
      const DeepCollectionEquality().hash(_this.descriptionI18n),
      _this.enforceUniqueVote,
      _this.id,
      _this.isClosed,
      const DeepCollectionEquality().hash(_this.latestAnswers),
      const DeepCollectionEquality().hash(_this.latestVotesByOption),
      _this.maxVotesAllowed,
      _this.name,
      const DeepCollectionEquality().hash(_this.nameI18n),
      const DeepCollectionEquality().hash(_this.options),
      const DeepCollectionEquality().hash(_this.ownVotes),
      _this.updatedAt,
      _this.voteCount,
      const DeepCollectionEquality().hash(_this.voteCountsByOption),
      _this.votingVisibility,
    ]);
  }

  @override
  String toString() {
    final _this = this as PollResponseData;
    return 'PollResponseData(allowAnswers: ${_this.allowAnswers}, allowUserSuggestedOptions: ${_this.allowUserSuggestedOptions}, answersCount: ${_this.answersCount}, createdAt: ${_this.createdAt}, createdBy: ${_this.createdBy}, createdById: ${_this.createdById}, custom: ${_this.custom}, description: ${_this.description}, descriptionI18n: ${_this.descriptionI18n}, enforceUniqueVote: ${_this.enforceUniqueVote}, id: ${_this.id}, isClosed: ${_this.isClosed}, latestAnswers: ${_this.latestAnswers}, latestVotesByOption: ${_this.latestVotesByOption}, maxVotesAllowed: ${_this.maxVotesAllowed}, name: ${_this.name}, nameI18n: ${_this.nameI18n}, options: ${_this.options}, ownVotes: ${_this.ownVotes}, updatedAt: ${_this.updatedAt}, voteCount: ${_this.voteCount}, voteCountsByOption: ${_this.voteCountsByOption}, votingVisibility: ${_this.votingVisibility})';
  }
}
