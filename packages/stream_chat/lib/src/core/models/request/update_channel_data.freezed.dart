// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_channel_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateChannelData {
  /// Create a copy of UpdateChannelData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateChannelDataCopyWith<UpdateChannelData> get copyWith => _$UpdateChannelDataCopyWithImpl<UpdateChannelData>(
    this as UpdateChannelData,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as UpdateChannelData;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateChannelData &&
            const DeepCollectionEquality().equals(
              other.members,
              _this.members,
            ) &&
            const DeepCollectionEquality().equals(
              other.invites,
              _this.invites,
            ) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.frozen, _this.frozen) || other.frozen == _this.frozen) &&
            (identical(other.disabled, _this.disabled) || other.disabled == _this.disabled) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom));
  }

  @override
  int get hashCode {
    final _this = this as UpdateChannelData;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.members),
      const DeepCollectionEquality().hash(_this.invites),
      _this.team,
      _this.frozen,
      _this.disabled,
      const DeepCollectionEquality().hash(_this.custom),
    );
  }

  @override
  String toString() {
    final _this = this as UpdateChannelData;
    return 'UpdateChannelData(members: ${_this.members}, invites: ${_this.invites}, team: ${_this.team}, frozen: ${_this.frozen}, disabled: ${_this.disabled}, custom: ${_this.custom})';
  }
}

/// @nodoc
abstract mixin class $UpdateChannelDataCopyWith<$Res> {
  factory $UpdateChannelDataCopyWith(
    UpdateChannelData value,
    $Res Function(UpdateChannelData) _then,
  ) = _$UpdateChannelDataCopyWithImpl;
  @useResult
  $Res call({
    List<ChannelMemberData>? members,
    List<ChannelMemberData>? invites,
    String? team,
    bool? frozen,
    bool? disabled,
    Map<String, Object?> custom,
  });
}

/// @nodoc
class _$UpdateChannelDataCopyWithImpl<$Res> implements $UpdateChannelDataCopyWith<$Res> {
  _$UpdateChannelDataCopyWithImpl(this._self, this._then);

  final UpdateChannelData _self;
  final $Res Function(UpdateChannelData) _then;

  /// Create a copy of UpdateChannelData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? members = freezed,
    Object? invites = freezed,
    Object? team = freezed,
    Object? frozen = freezed,
    Object? disabled = freezed,
    Object? custom = null,
  }) {
    return _then(
      UpdateChannelData(
        members: freezed == members
            ? _self.members
            : members // ignore: cast_nullable_to_non_nullable
                  as List<ChannelMemberData>?,
        invites: freezed == invites
            ? _self.invites
            : invites // ignore: cast_nullable_to_non_nullable
                  as List<ChannelMemberData>?,
        team: freezed == team
            ? _self.team
            : team // ignore: cast_nullable_to_non_nullable
                  as String?,
        frozen: freezed == frozen
            ? _self.frozen
            : frozen // ignore: cast_nullable_to_non_nullable
                  as bool?,
        disabled: freezed == disabled
            ? _self.disabled
            : disabled // ignore: cast_nullable_to_non_nullable
                  as bool?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
      ),
    );
  }
}
