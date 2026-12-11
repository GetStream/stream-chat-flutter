// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_users_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateUsersResponse {
  /// Create a copy of UpdateUsersResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateUsersResponseCopyWith<UpdateUsersResponse> get copyWith =>
      _$UpdateUsersResponseCopyWithImpl<UpdateUsersResponse>(
        this as UpdateUsersResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as UpdateUsersResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateUsersResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            const DeepCollectionEquality().equals(other.users, _this.users));
  }

  @override
  int get hashCode {
    final _this = this as UpdateUsersResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      const DeepCollectionEquality().hash(_this.users),
    );
  }

  @override
  String toString() {
    final _this = this as UpdateUsersResponse;
    return 'UpdateUsersResponse(duration: ${_this.duration}, users: ${_this.users})';
  }
}

/// @nodoc
abstract mixin class $UpdateUsersResponseCopyWith<$Res> {
  factory $UpdateUsersResponseCopyWith(
    UpdateUsersResponse value,
    $Res Function(UpdateUsersResponse) _then,
  ) = _$UpdateUsersResponseCopyWithImpl;
  @useResult
  $Res call({String duration, Map<String, User> users});
}

/// @nodoc
class _$UpdateUsersResponseCopyWithImpl<$Res> implements $UpdateUsersResponseCopyWith<$Res> {
  _$UpdateUsersResponseCopyWithImpl(this._self, this._then);

  final UpdateUsersResponse _self;
  final $Res Function(UpdateUsersResponse) _then;

  /// Create a copy of UpdateUsersResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? users = null}) {
    return _then(
      UpdateUsersResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        users: null == users
            ? _self.users
            : users // ignore: cast_nullable_to_non_nullable
                  as Map<String, User>,
      ),
    );
  }
}
