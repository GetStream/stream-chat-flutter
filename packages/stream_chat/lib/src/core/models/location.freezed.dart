// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Location {
  /// Create a copy of Location
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LocationCopyWith<Location> get copyWith => _$LocationCopyWithImpl<Location>(this as Location, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Location;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Location &&
            (identical(other.channelCid, _this.channelCid) || other.channelCid == _this.channelCid) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId) &&
            (identical(other.latitude, _this.latitude) || other.latitude == _this.latitude) &&
            (identical(other.longitude, _this.longitude) || other.longitude == _this.longitude) &&
            (identical(other.createdByDeviceId, _this.createdByDeviceId) ||
                other.createdByDeviceId == _this.createdByDeviceId) &&
            (identical(other.endAt, _this.endAt) || other.endAt == _this.endAt) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
  }

  @override
  int get hashCode {
    final _this = this as Location;
    return Object.hash(
      runtimeType,
      _this.channelCid,
      _this.channel,
      _this.messageId,
      _this.message,
      _this.userId,
      _this.latitude,
      _this.longitude,
      _this.createdByDeviceId,
      _this.endAt,
      _this.createdAt,
      _this.updatedAt,
    );
  }

  @override
  String toString() {
    final _this = this as Location;
    return 'Location(channelCid: ${_this.channelCid}, channel: ${_this.channel}, messageId: ${_this.messageId}, message: ${_this.message}, userId: ${_this.userId}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, createdByDeviceId: ${_this.createdByDeviceId}, endAt: ${_this.endAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
  }
}

/// @nodoc
abstract mixin class $LocationCopyWith<$Res> {
  factory $LocationCopyWith(Location value, $Res Function(Location) _then) = _$LocationCopyWithImpl;
  @useResult
  $Res call({
    String? channelCid,
    ChannelModel? channel,
    String? messageId,
    Message? message,
    String? userId,
    double latitude,
    double longitude,
    String? createdByDeviceId,
    DateTime? endAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });

  $ChannelModelCopyWith<$Res>? get channel;
}

/// @nodoc
class _$LocationCopyWithImpl<$Res> implements $LocationCopyWith<$Res> {
  _$LocationCopyWithImpl(this._self, this._then);

  final Location _self;
  final $Res Function(Location) _then;

  /// Create a copy of Location
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? channelCid = freezed,
    Object? channel = freezed,
    Object? messageId = freezed,
    Object? message = freezed,
    Object? userId = freezed,
    Object? latitude = null,
    Object? longitude = null,
    Object? createdByDeviceId = freezed,
    Object? endAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      Location(
        channelCid: freezed == channelCid
            ? _self.channelCid
            : channelCid // ignore: cast_nullable_to_non_nullable
                  as String?,
        channel: freezed == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel?,
        messageId: freezed == messageId
            ? _self.messageId
            : messageId // ignore: cast_nullable_to_non_nullable
                  as String?,
        message: freezed == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as Message?,
        userId: freezed == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String?,
        latitude: null == latitude
            ? _self.latitude
            : latitude // ignore: cast_nullable_to_non_nullable
                  as double,
        longitude: null == longitude
            ? _self.longitude
            : longitude // ignore: cast_nullable_to_non_nullable
                  as double,
        createdByDeviceId: freezed == createdByDeviceId
            ? _self.createdByDeviceId
            : createdByDeviceId // ignore: cast_nullable_to_non_nullable
                  as String?,
        endAt: freezed == endAt
            ? _self.endAt
            : endAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _self.updatedAt!
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }

  /// Create a copy of Location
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
