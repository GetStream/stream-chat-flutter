// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_user_group_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateUserGroupResponse {
  /// Create a copy of CreateUserGroupResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateUserGroupResponseCopyWith<CreateUserGroupResponse> get copyWith =>
      _$CreateUserGroupResponseCopyWithImpl<CreateUserGroupResponse>(
        this as CreateUserGroupResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as CreateUserGroupResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateUserGroupResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.userGroup, _this.userGroup) || other.userGroup == _this.userGroup));
  }

  @override
  int get hashCode {
    final _this = this as CreateUserGroupResponse;
    return Object.hash(runtimeType, _this.duration, _this.userGroup);
  }

  @override
  String toString() {
    final _this = this as CreateUserGroupResponse;
    return 'CreateUserGroupResponse(duration: ${_this.duration}, userGroup: ${_this.userGroup})';
  }
}

/// @nodoc
abstract mixin class $CreateUserGroupResponseCopyWith<$Res> {
  factory $CreateUserGroupResponseCopyWith(
    CreateUserGroupResponse value,
    $Res Function(CreateUserGroupResponse) _then,
  ) = _$CreateUserGroupResponseCopyWithImpl;
  @useResult
  $Res call({String duration, UserGroup? userGroup});

  $UserGroupCopyWith<$Res>? get userGroup;
}

/// @nodoc
class _$CreateUserGroupResponseCopyWithImpl<$Res> implements $CreateUserGroupResponseCopyWith<$Res> {
  _$CreateUserGroupResponseCopyWithImpl(this._self, this._then);

  final CreateUserGroupResponse _self;
  final $Res Function(CreateUserGroupResponse) _then;

  /// Create a copy of CreateUserGroupResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? userGroup = freezed}) {
    return _then(
      CreateUserGroupResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        userGroup: freezed == userGroup
            ? _self.userGroup
            : userGroup // ignore: cast_nullable_to_non_nullable
                  as UserGroup?,
      ),
    );
  }

  /// Create a copy of CreateUserGroupResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserGroupCopyWith<$Res>? get userGroup {
    if (_self.userGroup == null) {
      return null;
    }

    return $UserGroupCopyWith<$Res>(_self.userGroup!, (value) {
      return _then(_self.copyWith(userGroup: value));
    });
  }
}
