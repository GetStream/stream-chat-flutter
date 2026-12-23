// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_group_member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserGroupMember {
  /// Create a copy of UserGroupMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserGroupMemberCopyWith<UserGroupMember> get copyWith => _$UserGroupMemberCopyWithImpl<UserGroupMember>(
    this as UserGroupMember,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as UserGroupMember;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserGroupMember &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.groupId, _this.groupId) || other.groupId == _this.groupId) &&
            (identical(other.isAdmin, _this.isAdmin) || other.isAdmin == _this.isAdmin) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as UserGroupMember;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      _this.groupId,
      _this.isAdmin,
      _this.userId,
    );
  }

  @override
  String toString() {
    final _this = this as UserGroupMember;
    return 'UserGroupMember(createdAt: ${_this.createdAt}, groupId: ${_this.groupId}, isAdmin: ${_this.isAdmin}, userId: ${_this.userId})';
  }
}

/// @nodoc
abstract mixin class $UserGroupMemberCopyWith<$Res> {
  factory $UserGroupMemberCopyWith(
    UserGroupMember value,
    $Res Function(UserGroupMember) _then,
  ) = _$UserGroupMemberCopyWithImpl;
  @useResult
  $Res call({DateTime createdAt, String groupId, bool isAdmin, String userId});
}

/// @nodoc
class _$UserGroupMemberCopyWithImpl<$Res> implements $UserGroupMemberCopyWith<$Res> {
  _$UserGroupMemberCopyWithImpl(this._self, this._then);

  final UserGroupMember _self;
  final $Res Function(UserGroupMember) _then;

  /// Create a copy of UserGroupMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createdAt = null,
    Object? groupId = null,
    Object? isAdmin = null,
    Object? userId = null,
  }) {
    return _then(
      UserGroupMember(
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        groupId: null == groupId
            ? _self.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        isAdmin: null == isAdmin
            ? _self.isAdmin
            : isAdmin // ignore: cast_nullable_to_non_nullable
                  as bool,
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}
