// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_channel_partial_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateChannelPartialResponse {
  /// Create a copy of UpdateChannelPartialResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateChannelPartialResponseCopyWith<UpdateChannelPartialResponse> get copyWith =>
      _$UpdateChannelPartialResponseCopyWithImpl<UpdateChannelPartialResponse>(
        this as UpdateChannelPartialResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as UpdateChannelPartialResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateChannelPartialResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.members,
              _this.members,
            ));
  }

  @override
  int get hashCode {
    final _this = this as UpdateChannelPartialResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      _this.channel,
      const DeepCollectionEquality().hash(_this.members),
    );
  }

  @override
  String toString() {
    final _this = this as UpdateChannelPartialResponse;
    return 'UpdateChannelPartialResponse(duration: ${_this.duration}, channel: ${_this.channel}, members: ${_this.members})';
  }
}

/// @nodoc
abstract mixin class $UpdateChannelPartialResponseCopyWith<$Res> {
  factory $UpdateChannelPartialResponseCopyWith(
    UpdateChannelPartialResponse value,
    $Res Function(UpdateChannelPartialResponse) _then,
  ) = _$UpdateChannelPartialResponseCopyWithImpl;
  @useResult
  $Res call({String duration, ChannelModel? channel, List<Member> members});

  $ChannelModelCopyWith<$Res>? get channel;
}

/// @nodoc
class _$UpdateChannelPartialResponseCopyWithImpl<$Res> implements $UpdateChannelPartialResponseCopyWith<$Res> {
  _$UpdateChannelPartialResponseCopyWithImpl(this._self, this._then);

  final UpdateChannelPartialResponse _self;
  final $Res Function(UpdateChannelPartialResponse) _then;

  /// Create a copy of UpdateChannelPartialResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
    Object? channel = freezed,
    Object? members = null,
  }) {
    return _then(
      UpdateChannelPartialResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        channel: freezed == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel?,
        members: null == members
            ? _self.members
            : members // ignore: cast_nullable_to_non_nullable
                  as List<Member>,
      ),
    );
  }

  /// Create a copy of UpdateChannelPartialResponse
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
