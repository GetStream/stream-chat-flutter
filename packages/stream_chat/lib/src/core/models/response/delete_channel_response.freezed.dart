// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delete_channel_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeleteChannelResponse {
  /// Create a copy of DeleteChannelResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteChannelResponseCopyWith<DeleteChannelResponse> get copyWith =>
      _$DeleteChannelResponseCopyWithImpl<DeleteChannelResponse>(
        this as DeleteChannelResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as DeleteChannelResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteChannelResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel));
  }

  @override
  int get hashCode {
    final _this = this as DeleteChannelResponse;
    return Object.hash(runtimeType, _this.duration, _this.channel);
  }

  @override
  String toString() {
    final _this = this as DeleteChannelResponse;
    return 'DeleteChannelResponse(duration: ${_this.duration}, channel: ${_this.channel})';
  }
}

/// @nodoc
abstract mixin class $DeleteChannelResponseCopyWith<$Res> {
  factory $DeleteChannelResponseCopyWith(
    DeleteChannelResponse value,
    $Res Function(DeleteChannelResponse) _then,
  ) = _$DeleteChannelResponseCopyWithImpl;
  @useResult
  $Res call({String duration, ChannelModel? channel});

  $ChannelModelCopyWith<$Res>? get channel;
}

/// @nodoc
class _$DeleteChannelResponseCopyWithImpl<$Res> implements $DeleteChannelResponseCopyWith<$Res> {
  _$DeleteChannelResponseCopyWithImpl(this._self, this._then);

  final DeleteChannelResponse _self;
  final $Res Function(DeleteChannelResponse) _then;

  /// Create a copy of DeleteChannelResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? channel = freezed}) {
    return _then(
      DeleteChannelResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        channel: freezed == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel?,
      ),
    );
  }

  /// Create a copy of DeleteChannelResponse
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
