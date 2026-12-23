// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'truncate_channel_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TruncateChannelResponse {
  /// Create a copy of TruncateChannelResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TruncateChannelResponseCopyWith<TruncateChannelResponse> get copyWith =>
      _$TruncateChannelResponseCopyWithImpl<TruncateChannelResponse>(
        this as TruncateChannelResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as TruncateChannelResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TruncateChannelResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.message, _this.message) || other.message == _this.message));
  }

  @override
  int get hashCode {
    final _this = this as TruncateChannelResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      _this.channel,
      _this.message,
    );
  }

  @override
  String toString() {
    final _this = this as TruncateChannelResponse;
    return 'TruncateChannelResponse(duration: ${_this.duration}, channel: ${_this.channel}, message: ${_this.message})';
  }
}

/// @nodoc
abstract mixin class $TruncateChannelResponseCopyWith<$Res> {
  factory $TruncateChannelResponseCopyWith(
    TruncateChannelResponse value,
    $Res Function(TruncateChannelResponse) _then,
  ) = _$TruncateChannelResponseCopyWithImpl;
  @useResult
  $Res call({String duration, ChannelModel? channel, Message? message});

  $ChannelModelCopyWith<$Res>? get channel;
}

/// @nodoc
class _$TruncateChannelResponseCopyWithImpl<$Res> implements $TruncateChannelResponseCopyWith<$Res> {
  _$TruncateChannelResponseCopyWithImpl(this._self, this._then);

  final TruncateChannelResponse _self;
  final $Res Function(TruncateChannelResponse) _then;

  /// Create a copy of TruncateChannelResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
    Object? channel = freezed,
    Object? message = freezed,
  }) {
    return _then(
      TruncateChannelResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        channel: freezed == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel?,
        message: freezed == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as Message?,
      ),
    );
  }

  /// Create a copy of TruncateChannelResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChannelModelCopyWith<$Res>? get channel {
    if (_self.channel == null) {
      return null;
    }

    return $ChannelModelCopyWith<$Res>(_self.channel!, (value) {
      return _then(_self.copyWith(channel: value));
    });
  }
}
