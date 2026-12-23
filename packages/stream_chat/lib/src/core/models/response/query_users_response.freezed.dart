// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_users_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryUsersResponse {
  /// Create a copy of QueryUsersResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QueryUsersResponseCopyWith<QueryUsersResponse> get copyWith => _$QueryUsersResponseCopyWithImpl<QueryUsersResponse>(
    this as QueryUsersResponse,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as QueryUsersResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryUsersResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            const DeepCollectionEquality().equals(other.users, _this.users));
  }

  @override
  int get hashCode {
    final _this = this as QueryUsersResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      const DeepCollectionEquality().hash(_this.users),
    );
  }

  @override
  String toString() {
    final _this = this as QueryUsersResponse;
    return 'QueryUsersResponse(duration: ${_this.duration}, users: ${_this.users})';
  }
}

/// @nodoc
abstract mixin class $QueryUsersResponseCopyWith<$Res> {
  factory $QueryUsersResponseCopyWith(
    QueryUsersResponse value,
    $Res Function(QueryUsersResponse) _then,
  ) = _$QueryUsersResponseCopyWithImpl;
  @useResult
  $Res call({String duration, List<User> users});
}

/// @nodoc
class _$QueryUsersResponseCopyWithImpl<$Res> implements $QueryUsersResponseCopyWith<$Res> {
  _$QueryUsersResponseCopyWithImpl(this._self, this._then);

  final QueryUsersResponse _self;
  final $Res Function(QueryUsersResponse) _then;

  /// Create a copy of QueryUsersResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? users = null}) {
    return _then(
      QueryUsersResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        users: null == users
            ? _self.users
            : users // ignore: cast_nullable_to_non_nullable
                  as List<User>,
      ),
    );
  }
}
