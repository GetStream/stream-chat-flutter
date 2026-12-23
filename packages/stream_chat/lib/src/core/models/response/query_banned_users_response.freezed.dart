// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_banned_users_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryBannedUsersResponse {
  /// Create a copy of QueryBannedUsersResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QueryBannedUsersResponseCopyWith<QueryBannedUsersResponse> get copyWith =>
      _$QueryBannedUsersResponseCopyWithImpl<QueryBannedUsersResponse>(
        this as QueryBannedUsersResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as QueryBannedUsersResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryBannedUsersResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            const DeepCollectionEquality().equals(other.bans, _this.bans));
  }

  @override
  int get hashCode {
    final _this = this as QueryBannedUsersResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      const DeepCollectionEquality().hash(_this.bans),
    );
  }

  @override
  String toString() {
    final _this = this as QueryBannedUsersResponse;
    return 'QueryBannedUsersResponse(duration: ${_this.duration}, bans: ${_this.bans})';
  }
}

/// @nodoc
abstract mixin class $QueryBannedUsersResponseCopyWith<$Res> {
  factory $QueryBannedUsersResponseCopyWith(
    QueryBannedUsersResponse value,
    $Res Function(QueryBannedUsersResponse) _then,
  ) = _$QueryBannedUsersResponseCopyWithImpl;
  @useResult
  $Res call({String duration, List<BannedUser> bans});
}

/// @nodoc
class _$QueryBannedUsersResponseCopyWithImpl<$Res> implements $QueryBannedUsersResponseCopyWith<$Res> {
  _$QueryBannedUsersResponseCopyWithImpl(this._self, this._then);

  final QueryBannedUsersResponse _self;
  final $Res Function(QueryBannedUsersResponse) _then;

  /// Create a copy of QueryBannedUsersResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? bans = null}) {
    return _then(
      QueryBannedUsersResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        bans: null == bans
            ? _self.bans
            : bans // ignore: cast_nullable_to_non_nullable
                  as List<BannedUser>,
      ),
    );
  }
}
