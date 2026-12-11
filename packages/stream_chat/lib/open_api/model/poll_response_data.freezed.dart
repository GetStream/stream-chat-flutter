// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'poll_response_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PollResponseData {
  bool get allowAnswers;
  bool get allowUserSuggestedOptions;
  int get answersCount;
  DateTime get createdAt;
  UserResponse? get createdBy;
  String get createdById;
  Map<String, Object?> get custom;
  String get description;
  Map<String, String>? get descriptionI18n;
  bool get enforceUniqueVote;
  String get id;
  bool? get isClosed;
  List<PollVoteResponseData> get latestAnswers;
  Map<String, List<PollVoteResponseData>> get latestVotesByOption;
  int? get maxVotesAllowed;
  String get name;
  Map<String, String>? get nameI18n;
  List<PollOptionResponseData> get options;
  List<PollVoteResponseData> get ownVotes;
  DateTime get updatedAt;
  int get voteCount;
  Map<String, int> get voteCountsByOption;
  VotingVisibility get votingVisibility;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PollResponseData &&
            (identical(other.allowAnswers, allowAnswers) || other.allowAnswers == allowAnswers) &&
            (identical(
                  other.allowUserSuggestedOptions,
                  allowUserSuggestedOptions,
                ) ||
                other.allowUserSuggestedOptions == allowUserSuggestedOptions) &&
            (identical(other.answersCount, answersCount) || other.answersCount == answersCount) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.createdBy, createdBy) || other.createdBy == createdBy) &&
            (identical(other.createdById, createdById) || other.createdById == createdById) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.description, description) || other.description == description) &&
            const DeepCollectionEquality().equals(
              other.descriptionI18n,
              descriptionI18n,
            ) &&
            (identical(other.enforceUniqueVote, enforceUniqueVote) || other.enforceUniqueVote == enforceUniqueVote) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.isClosed, isClosed) || other.isClosed == isClosed) &&
            const DeepCollectionEquality().equals(
              other.latestAnswers,
              latestAnswers,
            ) &&
            const DeepCollectionEquality().equals(
              other.latestVotesByOption,
              latestVotesByOption,
            ) &&
            (identical(other.maxVotesAllowed, maxVotesAllowed) || other.maxVotesAllowed == maxVotesAllowed) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other.nameI18n, nameI18n) &&
            const DeepCollectionEquality().equals(other.options, options) &&
            const DeepCollectionEquality().equals(other.ownVotes, ownVotes) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.voteCount, voteCount) || other.voteCount == voteCount) &&
            const DeepCollectionEquality().equals(
              other.voteCountsByOption,
              voteCountsByOption,
            ) &&
            (identical(other.votingVisibility, votingVisibility) || other.votingVisibility == votingVisibility));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    allowAnswers,
    allowUserSuggestedOptions,
    answersCount,
    createdAt,
    createdBy,
    createdById,
    const DeepCollectionEquality().hash(custom),
    description,
    const DeepCollectionEquality().hash(descriptionI18n),
    enforceUniqueVote,
    id,
    isClosed,
    const DeepCollectionEquality().hash(latestAnswers),
    const DeepCollectionEquality().hash(latestVotesByOption),
    maxVotesAllowed,
    name,
    const DeepCollectionEquality().hash(nameI18n),
    const DeepCollectionEquality().hash(options),
    const DeepCollectionEquality().hash(ownVotes),
    updatedAt,
    voteCount,
    const DeepCollectionEquality().hash(voteCountsByOption),
    votingVisibility,
  ]);

  @override
  String toString() {
    return 'PollResponseData(allowAnswers: $allowAnswers, allowUserSuggestedOptions: $allowUserSuggestedOptions, answersCount: $answersCount, createdAt: $createdAt, createdBy: $createdBy, createdById: $createdById, custom: $custom, description: $description, descriptionI18n: $descriptionI18n, enforceUniqueVote: $enforceUniqueVote, id: $id, isClosed: $isClosed, latestAnswers: $latestAnswers, latestVotesByOption: $latestVotesByOption, maxVotesAllowed: $maxVotesAllowed, name: $name, nameI18n: $nameI18n, options: $options, ownVotes: $ownVotes, updatedAt: $updatedAt, voteCount: $voteCount, voteCountsByOption: $voteCountsByOption, votingVisibility: $votingVisibility)';
  }
}
