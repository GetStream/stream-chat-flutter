// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'poll_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PollResponse {
  /// Create a copy of PollResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PollResponseCopyWith<PollResponse> get copyWith => _$PollResponseCopyWithImpl<PollResponse>(
    this as PollResponse,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as PollResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PollResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.poll, _this.poll) || other.poll == _this.poll));
  }

  @override
  int get hashCode {
    final _this = this as PollResponse;
    return Object.hash(runtimeType, _this.duration, _this.poll);
  }

  @override
  String toString() {
    final _this = this as PollResponse;
    return 'PollResponse(duration: ${_this.duration}, poll: ${_this.poll})';
  }
}

/// @nodoc
abstract mixin class $PollResponseCopyWith<$Res> {
  factory $PollResponseCopyWith(
    PollResponse value,
    $Res Function(PollResponse) _then,
  ) = _$PollResponseCopyWithImpl;
  @useResult
  $Res call({String duration, Poll poll});

  $PollCopyWith<$Res> get poll;
}

/// @nodoc
class _$PollResponseCopyWithImpl<$Res> implements $PollResponseCopyWith<$Res> {
  _$PollResponseCopyWithImpl(this._self, this._then);

  final PollResponse _self;
  final $Res Function(PollResponse) _then;

  /// Create a copy of PollResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? poll = null}) {
    return _then(
      PollResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        poll: null == poll
            ? _self.poll
            : poll // ignore: cast_nullable_to_non_nullable
                  as Poll,
      ),
    );
  }

  /// Create a copy of PollResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PollCopyWith<$Res> get poll {
    return $PollCopyWith<$Res>(_self.poll, (value) {
      return _then(_self.copyWith(poll: value));
    });
  }
}
