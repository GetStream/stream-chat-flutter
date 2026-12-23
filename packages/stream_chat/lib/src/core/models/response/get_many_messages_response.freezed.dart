// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_many_messages_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetManyMessagesResponse {
  /// Create a copy of GetManyMessagesResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetManyMessagesResponseCopyWith<GetManyMessagesResponse> get copyWith =>
      _$GetManyMessagesResponseCopyWithImpl<GetManyMessagesResponse>(
        this as GetManyMessagesResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as GetManyMessagesResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetManyMessagesResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            const DeepCollectionEquality().equals(
              other.messages,
              _this.messages,
            ));
  }

  @override
  int get hashCode {
    final _this = this as GetManyMessagesResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      const DeepCollectionEquality().hash(_this.messages),
    );
  }

  @override
  String toString() {
    final _this = this as GetManyMessagesResponse;
    return 'GetManyMessagesResponse(duration: ${_this.duration}, messages: ${_this.messages})';
  }
}

/// @nodoc
abstract mixin class $GetManyMessagesResponseCopyWith<$Res> {
  factory $GetManyMessagesResponseCopyWith(
    GetManyMessagesResponse value,
    $Res Function(GetManyMessagesResponse) _then,
  ) = _$GetManyMessagesResponseCopyWithImpl;
  @useResult
  $Res call({String duration, List<Message> messages});
}

/// @nodoc
class _$GetManyMessagesResponseCopyWithImpl<$Res> implements $GetManyMessagesResponseCopyWith<$Res> {
  _$GetManyMessagesResponseCopyWithImpl(this._self, this._then);

  final GetManyMessagesResponse _self;
  final $Res Function(GetManyMessagesResponse) _then;

  /// Create a copy of GetManyMessagesResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? messages = null}) {
    return _then(
      GetManyMessagesResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        messages: null == messages
            ? _self.messages
            : messages // ignore: cast_nullable_to_non_nullable
                  as List<Message>,
      ),
    );
  }
}
