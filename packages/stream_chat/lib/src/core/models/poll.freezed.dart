// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'poll.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Poll {
  /// Create a copy of Poll
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PollCopyWith<Poll> get copyWith => _$PollCopyWithImpl<Poll>(this as Poll, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Poll;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Poll &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            const DeepCollectionEquality().equals(
              other.nameI18n,
              _this.nameI18n,
            ) &&
            (identical(other.description, _this.description) || other.description == _this.description) &&
            const DeepCollectionEquality().equals(
              other.descriptionI18n,
              _this.descriptionI18n,
            ) &&
            const DeepCollectionEquality().equals(
              other.options,
              _this.options,
            ) &&
            (identical(other.votingVisibility, _this.votingVisibility) ||
                other.votingVisibility == _this.votingVisibility) &&
            (identical(other.enforceUniqueVote, _this.enforceUniqueVote) ||
                other.enforceUniqueVote == _this.enforceUniqueVote) &&
            (identical(other.maxVotesAllowed, _this.maxVotesAllowed) ||
                other.maxVotesAllowed == _this.maxVotesAllowed) &&
            (identical(
                  other.allowUserSuggestedOptions,
                  _this.allowUserSuggestedOptions,
                ) ||
                other.allowUserSuggestedOptions == _this.allowUserSuggestedOptions) &&
            (identical(other.allowAnswers, _this.allowAnswers) || other.allowAnswers == _this.allowAnswers) &&
            (identical(other.isClosed, _this.isClosed) || other.isClosed == _this.isClosed) &&
            (identical(other.answersCount, _this.answersCount) || other.answersCount == _this.answersCount) &&
            const DeepCollectionEquality().equals(
              other.voteCountsByOption,
              _this.voteCountsByOption,
            ) &&
            const DeepCollectionEquality().equals(
              other.latestVotesByOption,
              _this.latestVotesByOption,
            ) &&
            const DeepCollectionEquality().equals(
              other.latestVotes,
              _this.latestVotes,
            ) &&
            const DeepCollectionEquality().equals(
              other.latestAnswers,
              _this.latestAnswers,
            ) &&
            const DeepCollectionEquality().equals(
              other.ownVotesAndAnswers,
              _this.ownVotesAndAnswers,
            ) &&
            (identical(other.voteCount, _this.voteCount) || other.voteCount == _this.voteCount) &&
            const DeepCollectionEquality().equals(
              other.ownVotes,
              _this.ownVotes,
            ) &&
            const DeepCollectionEquality().equals(
              other.ownAnswers,
              _this.ownAnswers,
            ) &&
            (identical(other.createdById, _this.createdById) || other.createdById == _this.createdById) &&
            (identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom));
  }

  @override
  int get hashCode {
    final _this = this as Poll;
    return Object.hashAll([
      runtimeType,
      _this.id,
      _this.name,
      const DeepCollectionEquality().hash(_this.nameI18n),
      _this.description,
      const DeepCollectionEquality().hash(_this.descriptionI18n),
      const DeepCollectionEquality().hash(_this.options),
      _this.votingVisibility,
      _this.enforceUniqueVote,
      _this.maxVotesAllowed,
      _this.allowUserSuggestedOptions,
      _this.allowAnswers,
      _this.isClosed,
      _this.answersCount,
      const DeepCollectionEquality().hash(_this.voteCountsByOption),
      const DeepCollectionEquality().hash(_this.latestVotesByOption),
      const DeepCollectionEquality().hash(_this.latestVotes),
      const DeepCollectionEquality().hash(_this.latestAnswers),
      const DeepCollectionEquality().hash(_this.ownVotesAndAnswers),
      _this.voteCount,
      const DeepCollectionEquality().hash(_this.ownVotes),
      const DeepCollectionEquality().hash(_this.ownAnswers),
      _this.createdById,
      _this.createdBy,
      _this.createdAt,
      _this.updatedAt,
      const DeepCollectionEquality().hash(_this.custom),
    ]);
  }

  @override
  String toString() {
    final _this = this as Poll;
    return 'Poll(id: ${_this.id}, name: ${_this.name}, nameI18n: ${_this.nameI18n}, description: ${_this.description}, descriptionI18n: ${_this.descriptionI18n}, options: ${_this.options}, votingVisibility: ${_this.votingVisibility}, enforceUniqueVote: ${_this.enforceUniqueVote}, maxVotesAllowed: ${_this.maxVotesAllowed}, allowUserSuggestedOptions: ${_this.allowUserSuggestedOptions}, allowAnswers: ${_this.allowAnswers}, isClosed: ${_this.isClosed}, answersCount: ${_this.answersCount}, voteCountsByOption: ${_this.voteCountsByOption}, latestVotesByOption: ${_this.latestVotesByOption}, latestVotes: ${_this.latestVotes}, latestAnswers: ${_this.latestAnswers}, ownVotesAndAnswers: ${_this.ownVotesAndAnswers}, voteCount: ${_this.voteCount}, ownVotes: ${_this.ownVotes}, ownAnswers: ${_this.ownAnswers}, createdById: ${_this.createdById}, createdBy: ${_this.createdBy}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, custom: ${_this.custom})';
  }
}

/// @nodoc
abstract mixin class $PollCopyWith<$Res> {
  factory $PollCopyWith(Poll value, $Res Function(Poll) _then) = _$PollCopyWithImpl;
  @useResult
  $Res call({
    String? id,
    String name,
    Map<String, String>? nameI18n,
    String? description,
    Map<String, String>? descriptionI18n,
    List<PollOption> options,
    VotingVisibility votingVisibility,
    bool enforceUniqueVote,
    int? maxVotesAllowed,
    bool allowAnswers,
    List<PollVote> latestAnswers,
    int answersCount,
    bool allowUserSuggestedOptions,
    bool isClosed,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, int> voteCountsByOption,
    int voteCount,
    Map<String, List<PollVote>> latestVotesByOption,
    String? createdById,
    User? createdBy,
    List<PollVote> ownVotesAndAnswers,
    Map<String, Object?> custom,
  });
}

/// @nodoc
class _$PollCopyWithImpl<$Res> implements $PollCopyWith<$Res> {
  _$PollCopyWithImpl(this._self, this._then);

  final Poll _self;
  final $Res Function(Poll) _then;

  /// Create a copy of Poll
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = null,
    Object? nameI18n = freezed,
    Object? description = freezed,
    Object? descriptionI18n = freezed,
    Object? options = null,
    Object? votingVisibility = null,
    Object? enforceUniqueVote = null,
    Object? maxVotesAllowed = freezed,
    Object? allowAnswers = null,
    Object? latestAnswers = null,
    Object? answersCount = null,
    Object? allowUserSuggestedOptions = null,
    Object? isClosed = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? voteCountsByOption = null,
    Object? voteCount = null,
    Object? latestVotesByOption = null,
    Object? createdById = freezed,
    Object? createdBy = freezed,
    Object? ownVotesAndAnswers = null,
    Object? custom = null,
  }) {
    return _then(
      Poll(
        id: freezed == id
            ? _self.id!
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        nameI18n: freezed == nameI18n
            ? _self.nameI18n
            : nameI18n // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>?,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        descriptionI18n: freezed == descriptionI18n
            ? _self.descriptionI18n
            : descriptionI18n // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>?,
        options: null == options
            ? _self.options
            : options // ignore: cast_nullable_to_non_nullable
                  as List<PollOption>,
        votingVisibility: null == votingVisibility
            ? _self.votingVisibility
            : votingVisibility // ignore: cast_nullable_to_non_nullable
                  as VotingVisibility,
        enforceUniqueVote: null == enforceUniqueVote
            ? _self.enforceUniqueVote
            : enforceUniqueVote // ignore: cast_nullable_to_non_nullable
                  as bool,
        maxVotesAllowed: freezed == maxVotesAllowed
            ? _self.maxVotesAllowed
            : maxVotesAllowed // ignore: cast_nullable_to_non_nullable
                  as int?,
        allowAnswers: null == allowAnswers
            ? _self.allowAnswers
            : allowAnswers // ignore: cast_nullable_to_non_nullable
                  as bool,
        latestAnswers: null == latestAnswers
            ? _self.latestAnswers
            : latestAnswers // ignore: cast_nullable_to_non_nullable
                  as List<PollVote>,
        answersCount: null == answersCount
            ? _self.answersCount
            : answersCount // ignore: cast_nullable_to_non_nullable
                  as int,
        allowUserSuggestedOptions: null == allowUserSuggestedOptions
            ? _self.allowUserSuggestedOptions
            : allowUserSuggestedOptions // ignore: cast_nullable_to_non_nullable
                  as bool,
        isClosed: null == isClosed
            ? _self.isClosed
            : isClosed // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _self.updatedAt!
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        voteCountsByOption: null == voteCountsByOption
            ? _self.voteCountsByOption
            : voteCountsByOption // ignore: cast_nullable_to_non_nullable
                  as Map<String, int>,
        voteCount: null == voteCount
            ? _self.voteCount
            : voteCount // ignore: cast_nullable_to_non_nullable
                  as int,
        latestVotesByOption: null == latestVotesByOption
            ? _self.latestVotesByOption
            : latestVotesByOption // ignore: cast_nullable_to_non_nullable
                  as Map<String, List<PollVote>>,
        createdById: freezed == createdById
            ? _self.createdById
            : createdById // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdBy: freezed == createdBy
            ? _self.createdBy
            : createdBy // ignore: cast_nullable_to_non_nullable
                  as User?,
        ownVotesAndAnswers: null == ownVotesAndAnswers
            ? _self.ownVotesAndAnswers
            : ownVotesAndAnswers // ignore: cast_nullable_to_non_nullable
                  as List<PollVote>,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
      ),
    );
  }
}
