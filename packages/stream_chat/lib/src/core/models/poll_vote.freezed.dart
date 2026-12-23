// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'poll_vote.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PollVote {
  /// Create a copy of PollVote
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PollVoteCopyWith<PollVote> get copyWith => _$PollVoteCopyWithImpl<PollVote>(this as PollVote, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as PollVote;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PollVote &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.pollId, _this.pollId) || other.pollId == _this.pollId) &&
            (identical(other.optionId, _this.optionId) || other.optionId == _this.optionId) &&
            (identical(other.answerText, _this.answerText) || other.answerText == _this.answerText) &&
            const DeepCollectionEquality().equals(
              other.answerTextI18n,
              _this.answerTextI18n,
            ) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as PollVote;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.pollId,
      _this.optionId,
      _this.answerText,
      const DeepCollectionEquality().hash(_this.answerTextI18n),
      _this.createdAt,
      _this.updatedAt,
      _this.userId,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as PollVote;
    return 'PollVote(id: ${_this.id}, pollId: ${_this.pollId}, optionId: ${_this.optionId}, answerText: ${_this.answerText}, answerTextI18n: ${_this.answerTextI18n}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, userId: ${_this.userId}, user: ${_this.user})';
  }
}

/// @nodoc
abstract mixin class $PollVoteCopyWith<$Res> {
  factory $PollVoteCopyWith(PollVote value, $Res Function(PollVote) _then) = _$PollVoteCopyWithImpl;
  @useResult
  $Res call({
    String? id,
    String? pollId,
    String? optionId,
    String? answerText,
    Map<String, String>? answerTextI18n,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? userId,
    User? user,
  });
}

/// @nodoc
class _$PollVoteCopyWithImpl<$Res> implements $PollVoteCopyWith<$Res> {
  _$PollVoteCopyWithImpl(this._self, this._then);

  final PollVote _self;
  final $Res Function(PollVote) _then;

  /// Create a copy of PollVote
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? pollId = freezed,
    Object? optionId = freezed,
    Object? answerText = freezed,
    Object? answerTextI18n = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? userId = freezed,
    Object? user = freezed,
  }) {
    return _then(
      PollVote(
        id: freezed == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        pollId: freezed == pollId
            ? _self.pollId
            : pollId // ignore: cast_nullable_to_non_nullable
                  as String?,
        optionId: freezed == optionId
            ? _self.optionId
            : optionId // ignore: cast_nullable_to_non_nullable
                  as String?,
        answerText: freezed == answerText
            ? _self.answerText
            : answerText // ignore: cast_nullable_to_non_nullable
                  as String?,
        answerTextI18n: freezed == answerTextI18n
            ? _self.answerTextI18n
            : answerTextI18n // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>?,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _self.updatedAt!
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        userId: freezed == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String?,
        user: freezed == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User?,
      ),
    );
  }
}
