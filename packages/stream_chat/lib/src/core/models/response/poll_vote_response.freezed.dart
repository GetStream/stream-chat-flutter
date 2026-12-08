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
  /// Create a copy of PollVoteResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PollVoteResponseCopyWith<PollVoteResponse> get copyWith => _$PollVoteResponseCopyWithImpl<PollVoteResponse>(
    this as PollVoteResponse,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as PollVoteResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PollVoteResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.vote, _this.vote) || other.vote == _this.vote));
  }

  @override
  int get hashCode {
    final _this = this as PollVoteResponse;
    return Object.hash(runtimeType, _this.duration, _this.vote);
  }

  @override
  String toString() {
    final _this = this as PollVoteResponse;
    return 'PollVoteResponse(duration: ${_this.duration}, vote: ${_this.vote})';
  }
}

/// @nodoc
abstract mixin class $PollVoteResponseCopyWith<$Res> {
  factory $PollVoteResponseCopyWith(
    PollVoteResponse value,
    $Res Function(PollVoteResponse) _then,
  ) = _$PollVoteResponseCopyWithImpl;
  @useResult
  $Res call({String duration, PollVote? vote});

  $PollVoteCopyWith<$Res>? get vote;
}

/// @nodoc
class _$PollVoteResponseCopyWithImpl<$Res> implements $PollVoteResponseCopyWith<$Res> {
  _$PollVoteResponseCopyWithImpl(this._self, this._then);

  final PollVoteResponse _self;
  final $Res Function(PollVoteResponse) _then;

  /// Create a copy of PollVoteResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? vote = freezed}) {
    return _then(
      PollVoteResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        vote: freezed == vote
            ? _self.vote
            : vote // ignore: cast_nullable_to_non_nullable
                  as PollVote?,
      ),
    );
  }

  /// Create a copy of PollVoteResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PollVoteCopyWith<$Res>? get vote {
    if (_self.vote == null) {
      return null;
    }

    return $PollVoteCopyWith<$Res>(_self.vote!, (value) {
      return _then(_self.copyWith(vote: value));
    });
  }
}
