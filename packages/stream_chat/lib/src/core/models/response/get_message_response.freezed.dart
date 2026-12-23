// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_message_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetMessageResponse {
  /// Create a copy of GetMessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetMessageResponseCopyWith<GetMessageResponse> get copyWith => _$GetMessageResponseCopyWithImpl<GetMessageResponse>(
    this as GetMessageResponse,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as GetMessageResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetMessageResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel));
  }

  @override
  int get hashCode {
    final _this = this as GetMessageResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      _this.message,
      _this.channel,
    );
  }

  @override
  String toString() {
    final _this = this as GetMessageResponse;
    return 'GetMessageResponse(duration: ${_this.duration}, message: ${_this.message}, channel: ${_this.channel})';
  }
}

/// @nodoc
abstract mixin class $GetMessageResponseCopyWith<$Res> {
  factory $GetMessageResponseCopyWith(
    GetMessageResponse value,
    $Res Function(GetMessageResponse) _then,
  ) = _$GetMessageResponseCopyWithImpl;
  @useResult
  $Res call({String duration, Message message, ChannelModel channel});

  $ChannelModelCopyWith<$Res> get channel;
}

/// @nodoc
class _$GetMessageResponseCopyWithImpl<$Res> implements $GetMessageResponseCopyWith<$Res> {
  _$GetMessageResponseCopyWithImpl(this._self, this._then);

  final GetMessageResponse _self;
  final $Res Function(GetMessageResponse) _then;

  /// Create a copy of GetMessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
    Object? message = null,
    Object? channel = null,
  }) {
    return _then(
      GetMessageResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as Message,
        channel: null == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel,
      ),
    );
  }

  /// Create a copy of GetMessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChannelModelCopyWith<$Res> get channel {
    return $ChannelModelCopyWith<$Res>(_self.channel, (value) {
      return _then(_self.copyWith(channel: value));
    });
  }
}
