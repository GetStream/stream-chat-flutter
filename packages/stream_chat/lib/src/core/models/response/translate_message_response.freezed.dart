// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'translate_message_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TranslateMessageResponse {
  /// Create a copy of TranslateMessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TranslateMessageResponseCopyWith<TranslateMessageResponse> get copyWith =>
      _$TranslateMessageResponseCopyWithImpl<TranslateMessageResponse>(
        this as TranslateMessageResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as TranslateMessageResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TranslateMessageResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.message, _this.message) || other.message == _this.message));
  }

  @override
  int get hashCode {
    final _this = this as TranslateMessageResponse;
    return Object.hash(runtimeType, _this.duration, _this.message);
  }

  @override
  String toString() {
    final _this = this as TranslateMessageResponse;
    return 'TranslateMessageResponse(duration: ${_this.duration}, message: ${_this.message})';
  }
}

/// @nodoc
abstract mixin class $TranslateMessageResponseCopyWith<$Res> {
  factory $TranslateMessageResponseCopyWith(
    TranslateMessageResponse value,
    $Res Function(TranslateMessageResponse) _then,
  ) = _$TranslateMessageResponseCopyWithImpl;
  @useResult
  $Res call({String duration, Message message});
}

/// @nodoc
class _$TranslateMessageResponseCopyWithImpl<$Res> implements $TranslateMessageResponseCopyWith<$Res> {
  _$TranslateMessageResponseCopyWithImpl(this._self, this._then);

  final TranslateMessageResponse _self;
  final $Res Function(TranslateMessageResponse) _then;

  /// Create a copy of TranslateMessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? message = null}) {
    return _then(
      TranslateMessageResponse(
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
