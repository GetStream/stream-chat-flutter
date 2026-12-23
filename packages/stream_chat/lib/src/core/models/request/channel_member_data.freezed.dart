// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_member_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelMemberData {
  /// Create a copy of ChannelMemberData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChannelMemberDataCopyWith<ChannelMemberData> get copyWith => _$ChannelMemberDataCopyWithImpl<ChannelMemberData>(
    this as ChannelMemberData,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as ChannelMemberData;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelMemberData &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId) &&
            (identical(other.channelRole, _this.channelRole) || other.channelRole == _this.channelRole) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom));
  }

  @override
  int get hashCode {
    final _this = this as ChannelMemberData;
    return Object.hash(
      runtimeType,
      _this.userId,
      _this.channelRole,
      const DeepCollectionEquality().hash(_this.custom),
    );
  }

  @override
  String toString() {
    final _this = this as ChannelMemberData;
    return 'ChannelMemberData(userId: ${_this.userId}, channelRole: ${_this.channelRole}, custom: ${_this.custom})';
  }
}

/// @nodoc
abstract mixin class $ChannelMemberDataCopyWith<$Res> {
  factory $ChannelMemberDataCopyWith(
    ChannelMemberData value,
    $Res Function(ChannelMemberData) _then,
  ) = _$ChannelMemberDataCopyWithImpl;
  @useResult
  $Res call({String userId, String? channelRole, Map<String, Object?> custom});
}

/// @nodoc
class _$ChannelMemberDataCopyWithImpl<$Res> implements $ChannelMemberDataCopyWith<$Res> {
  _$ChannelMemberDataCopyWithImpl(this._self, this._then);

  final ChannelMemberData _self;
  final $Res Function(ChannelMemberData) _then;

  /// Create a copy of ChannelMemberData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? channelRole = freezed,
    Object? custom = null,
  }) {
    return _then(
      ChannelMemberData(
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        channelRole: freezed == channelRole
            ? _self.channelRole
            : channelRole // ignore: cast_nullable_to_non_nullable
                  as String?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
      ),
    );
  }
}
