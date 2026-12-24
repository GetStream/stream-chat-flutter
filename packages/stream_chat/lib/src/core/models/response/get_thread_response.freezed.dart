// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_thread_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetThreadResponse {
  /// Create a copy of GetThreadResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetThreadResponseCopyWith<GetThreadResponse> get copyWith => _$GetThreadResponseCopyWithImpl<GetThreadResponse>(
    this as GetThreadResponse,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as GetThreadResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetThreadResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.thread, _this.thread) || other.thread == _this.thread));
  }

  @override
  int get hashCode {
    final _this = this as GetThreadResponse;
    return Object.hash(runtimeType, _this.duration, _this.thread);
  }

  @override
  String toString() {
    final _this = this as GetThreadResponse;
    return 'GetThreadResponse(duration: ${_this.duration}, thread: ${_this.thread})';
  }
}

/// @nodoc
abstract mixin class $GetThreadResponseCopyWith<$Res> {
  factory $GetThreadResponseCopyWith(
    GetThreadResponse value,
    $Res Function(GetThreadResponse) _then,
  ) = _$GetThreadResponseCopyWithImpl;
  @useResult
  $Res call({String duration, Thread thread});

  $ThreadCopyWith<$Res> get thread;
}

/// @nodoc
class _$GetThreadResponseCopyWithImpl<$Res> implements $GetThreadResponseCopyWith<$Res> {
  _$GetThreadResponseCopyWithImpl(this._self, this._then);

  final GetThreadResponse _self;
  final $Res Function(GetThreadResponse) _then;

  /// Create a copy of GetThreadResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? thread = null}) {
    return _then(
      GetThreadResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        thread: null == thread
            ? _self.thread
            : thread // ignore: cast_nullable_to_non_nullable
                  as Thread,
      ),
    );
  }

  /// Create a copy of GetThreadResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ThreadCopyWith<$Res> get thread {
    return $ThreadCopyWith<$Res>(_self.thread, (value) {
      return _then(_self.copyWith(thread: value));
    });
  }
}
