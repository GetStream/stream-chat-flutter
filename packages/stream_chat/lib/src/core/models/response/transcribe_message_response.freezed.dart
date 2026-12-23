// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transcribe_message_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TranscribeMessageResponse {
  /// Create a copy of TranscribeMessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TranscribeMessageResponseCopyWith<TranscribeMessageResponse> get copyWith =>
      _$TranscribeMessageResponseCopyWithImpl<TranscribeMessageResponse>(
        this as TranscribeMessageResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as TranscribeMessageResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TranscribeMessageResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.message, _this.message) || other.message == _this.message));
  }

  @override
  int get hashCode {
    final _this = this as TranscribeMessageResponse;
    return Object.hash(runtimeType, _this.duration, _this.message);
  }

  @override
  String toString() {
    final _this = this as TranscribeMessageResponse;
    return 'TranscribeMessageResponse(duration: ${_this.duration}, message: ${_this.message})';
  }
}

/// @nodoc
abstract mixin class $TranscribeMessageResponseCopyWith<$Res> {
  factory $TranscribeMessageResponseCopyWith(
    TranscribeMessageResponse value,
    $Res Function(TranscribeMessageResponse) _then,
  ) = _$TranscribeMessageResponseCopyWithImpl;
  @useResult
  $Res call({String duration, Message message});
}

/// @nodoc
class _$TranscribeMessageResponseCopyWithImpl<$Res> implements $TranscribeMessageResponseCopyWith<$Res> {
  _$TranscribeMessageResponseCopyWithImpl(this._self, this._then);

  final TranscribeMessageResponse _self;
  final $Res Function(TranscribeMessageResponse) _then;

  /// Create a copy of TranscribeMessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? message = null}) {
    return _then(
      TranscribeMessageResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as Message,
      ),
    );
  }
}
