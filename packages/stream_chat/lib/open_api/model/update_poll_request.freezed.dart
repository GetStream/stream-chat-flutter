// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_poll_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdatePollRequest {
  bool? get allowAnswers;
  bool? get allowUserSuggestedOptions;
  Map<String, Object?>? get custom;
  String? get description;
  bool? get enforceUniqueVote;
  String get id;
  bool? get isClosed;
  int? get maxVotesAllowed;
  String get name;
  List<PollOptionRequest>? get options;
  VotingVisibility? get votingVisibility;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdatePollRequest &&
            (identical(other.allowAnswers, allowAnswers) || other.allowAnswers == allowAnswers) &&
            (identical(
                  other.allowUserSuggestedOptions,
                  allowUserSuggestedOptions,
                ) ||
                other.allowUserSuggestedOptions == allowUserSuggestedOptions) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.description, description) || other.description == description) &&
            (identical(other.enforceUniqueVote, enforceUniqueVote) || other.enforceUniqueVote == enforceUniqueVote) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.isClosed, isClosed) || other.isClosed == isClosed) &&
            (identical(other.maxVotesAllowed, maxVotesAllowed) || other.maxVotesAllowed == maxVotesAllowed) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other.options, options) &&
            (identical(other.votingVisibility, votingVisibility) || other.votingVisibility == votingVisibility));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    allowAnswers,
    allowUserSuggestedOptions,
    const DeepCollectionEquality().hash(custom),
    description,
    enforceUniqueVote,
    id,
    isClosed,
    maxVotesAllowed,
    name,
    const DeepCollectionEquality().hash(options),
    votingVisibility,
  );

  @override
  String toString() {
    return 'UpdatePollRequest(allowAnswers: $allowAnswers, allowUserSuggestedOptions: $allowUserSuggestedOptions, custom: $custom, description: $description, enforceUniqueVote: $enforceUniqueVote, id: $id, isClosed: $isClosed, maxVotesAllowed: $maxVotesAllowed, name: $name, options: $options, votingVisibility: $votingVisibility)';
  }
}
