// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_channel_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateChannelResponse {
  /// Create a copy of UpdateChannelResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateChannelResponseCopyWith<UpdateChannelResponse> get copyWith =>
      _$UpdateChannelResponseCopyWithImpl<UpdateChannelResponse>(
        this as UpdateChannelResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as UpdateChannelResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateChannelResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.members,
              _this.members,
            ) &&
            (identical(other.message, _this.message) || other.message == _this.message));
  }

  @override
  int get hashCode {
    final _this = this as UpdateChannelResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      _this.channel,
      const DeepCollectionEquality().hash(_this.members),
      _this.message,
    );
  }

  @override
  String toString() {
    final _this = this as UpdateChannelResponse;
    return 'UpdateChannelResponse(duration: ${_this.duration}, channel: ${_this.channel}, members: ${_this.members}, message: ${_this.message})';
  }
}

/// @nodoc
abstract mixin class $UpdateChannelResponseCopyWith<$Res> {
  factory $UpdateChannelResponseCopyWith(
    UpdateChannelResponse value,
    $Res Function(UpdateChannelResponse) _then,
  ) = _$UpdateChannelResponseCopyWithImpl;
  @useResult
  $Res call({
    String duration,
    List<Member> members,
    ChannelModel? channel,
    Message? message,
  });

  $ChannelModelCopyWith<$Res>? get channel;
}

/// @nodoc
class _$UpdateChannelResponseCopyWithImpl<$Res> implements $UpdateChannelResponseCopyWith<$Res> {
  _$UpdateChannelResponseCopyWithImpl(this._self, this._then);

  final UpdateChannelResponse _self;
  final $Res Function(UpdateChannelResponse) _then;

  /// Create a copy of UpdateChannelResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
    Object? members = null,
    Object? channel = freezed,
    Object? message = freezed,
  }) {
    return _then(
      UpdateChannelResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        members: null == members
            ? _self.members
            : members // ignore: cast_nullable_to_non_nullable
                  as List<Member>,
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

  /// Create a copy of UpdateChannelResponse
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
