// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_message_partial_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateMessagePartialResponse {
  /// Create a copy of UpdateMessagePartialResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateMessagePartialResponseCopyWith<UpdateMessagePartialResponse> get copyWith =>
      _$UpdateMessagePartialResponseCopyWithImpl<UpdateMessagePartialResponse>(
        this as UpdateMessagePartialResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as UpdateMessagePartialResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateMessagePartialResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.message, _this.message) || other.message == _this.message));
  }

  @override
  int get hashCode {
    final _this = this as UpdateMessagePartialResponse;
    return Object.hash(runtimeType, _this.duration, _this.message);
  }

  @override
  String toString() {
    final _this = this as UpdateMessagePartialResponse;
    return 'UpdateMessagePartialResponse(duration: ${_this.duration}, message: ${_this.message})';
  }
}

/// @nodoc
abstract mixin class $UpdateMessagePartialResponseCopyWith<$Res> {
  factory $UpdateMessagePartialResponseCopyWith(
    UpdateMessagePartialResponse value,
    $Res Function(UpdateMessagePartialResponse) _then,
  ) = _$UpdateMessagePartialResponseCopyWithImpl;
  @useResult
  $Res call({String duration, Message? message});
}

/// @nodoc
class _$UpdateMessagePartialResponseCopyWithImpl<$Res> implements $UpdateMessagePartialResponseCopyWith<$Res> {
  _$UpdateMessagePartialResponseCopyWithImpl(this._self, this._then);

  final UpdateMessagePartialResponse _self;
  final $Res Function(UpdateMessagePartialResponse) _then;

  /// Create a copy of UpdateMessagePartialResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? message = freezed}) {
    return _then(
      UpdateMessagePartialResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        message: freezed == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as Message?,
      ),
    );
  }
}
