// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_user_groups_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListUserGroupsResponse {
  /// Create a copy of ListUserGroupsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ListUserGroupsResponseCopyWith<ListUserGroupsResponse> get copyWith =>
      _$ListUserGroupsResponseCopyWithImpl<ListUserGroupsResponse>(
        this as ListUserGroupsResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ListUserGroupsResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ListUserGroupsResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            const DeepCollectionEquality().equals(
              other.userGroups,
              _this.userGroups,
            ));
  }

  @override
  int get hashCode {
    final _this = this as ListUserGroupsResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      const DeepCollectionEquality().hash(_this.userGroups),
    );
  }

  @override
  String toString() {
    final _this = this as ListUserGroupsResponse;
    return 'ListUserGroupsResponse(duration: ${_this.duration}, userGroups: ${_this.userGroups})';
  }
}

/// @nodoc
abstract mixin class $ListUserGroupsResponseCopyWith<$Res> {
  factory $ListUserGroupsResponseCopyWith(
    ListUserGroupsResponse value,
    $Res Function(ListUserGroupsResponse) _then,
  ) = _$ListUserGroupsResponseCopyWithImpl;
  @useResult
  $Res call({String duration, List<UserGroup> userGroups});
}

/// @nodoc
class _$ListUserGroupsResponseCopyWithImpl<$Res> implements $ListUserGroupsResponseCopyWith<$Res> {
  _$ListUserGroupsResponseCopyWithImpl(this._self, this._then);

  final ListUserGroupsResponse _self;
  final $Res Function(ListUserGroupsResponse) _then;

  /// Create a copy of ListUserGroupsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? userGroups = null}) {
    return _then(
      ListUserGroupsResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        userGroups: null == userGroups
            ? _self.userGroups
            : userGroups // ignore: cast_nullable_to_non_nullable
                  as List<UserGroup>,
      ),
    );
  }
}
