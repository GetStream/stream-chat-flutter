// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_group.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserGroup {
  /// Create a copy of UserGroup
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserGroupCopyWith<UserGroup> get copyWith => _$UserGroupCopyWithImpl<UserGroup>(this as UserGroup, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as UserGroup;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserGroup &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy) &&
            (identical(other.description, _this.description) || other.description == _this.description) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            const DeepCollectionEquality().equals(
              other.members,
              _this.members,
            ) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.teamId, _this.teamId) || other.teamId == _this.teamId) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
  }

  @override
  int get hashCode {
    final _this = this as UserGroup;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      _this.createdBy,
      _this.description,
      _this.id,
      const DeepCollectionEquality().hash(_this.members),
      _this.name,
      _this.teamId,
      _this.updatedAt,
    );
  }

  @override
  String toString() {
    final _this = this as UserGroup;
    return 'UserGroup(createdAt: ${_this.createdAt}, createdBy: ${_this.createdBy}, description: ${_this.description}, id: ${_this.id}, members: ${_this.members}, name: ${_this.name}, teamId: ${_this.teamId}, updatedAt: ${_this.updatedAt})';
  }
}

/// @nodoc
abstract mixin class $UserGroupCopyWith<$Res> {
  factory $UserGroupCopyWith(UserGroup value, $Res Function(UserGroup) _then) = _$UserGroupCopyWithImpl;
  @useResult
  $Res call({
    DateTime createdAt,
    String? createdBy,
    String? description,
    String id,
    List<UserGroupMember>? members,
    String name,
    String? teamId,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$UserGroupCopyWithImpl<$Res> implements $UserGroupCopyWith<$Res> {
  _$UserGroupCopyWithImpl(this._self, this._then);

  final UserGroup _self;
  final $Res Function(UserGroup) _then;

  /// Create a copy of UserGroup
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createdAt = null,
    Object? createdBy = freezed,
    Object? description = freezed,
    Object? id = null,
    Object? members = freezed,
    Object? name = null,
    Object? teamId = freezed,
    Object? updatedAt = null,
  }) {
    return _then(
      UserGroup(
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        createdBy: freezed == createdBy
            ? _self.createdBy
            : createdBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        id: null == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        members: freezed == members
            ? _self.members
            : members // ignore: cast_nullable_to_non_nullable
                  as List<UserGroupMember>?,
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        teamId: freezed == teamId
            ? _self.teamId
            : teamId // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: null == updatedAt
            ? _self.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}
