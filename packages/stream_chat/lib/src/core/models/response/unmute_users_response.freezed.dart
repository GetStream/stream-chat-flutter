// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unmute_users_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnmuteUsersResponse {
  /// Create a copy of UnmuteUsersResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UnmuteUsersResponseCopyWith<UnmuteUsersResponse> get copyWith =>
      _$UnmuteUsersResponseCopyWithImpl<UnmuteUsersResponse>(
        this as UnmuteUsersResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as UnmuteUsersResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnmuteUsersResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            const DeepCollectionEquality().equals(
              other.nonExistingUsers,
              _this.nonExistingUsers,
            ));
  }

  @override
  int get hashCode {
    final _this = this as UnmuteUsersResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      const DeepCollectionEquality().hash(_this.nonExistingUsers),
    );
  }

  @override
  String toString() {
    final _this = this as UnmuteUsersResponse;
    return 'UnmuteUsersResponse(duration: ${_this.duration}, nonExistingUsers: ${_this.nonExistingUsers})';
  }
}

/// @nodoc
abstract mixin class $UnmuteUsersResponseCopyWith<$Res> {
  factory $UnmuteUsersResponseCopyWith(
    UnmuteUsersResponse value,
    $Res Function(UnmuteUsersResponse) _then,
  ) = _$UnmuteUsersResponseCopyWithImpl;
  @useResult
  $Res call({String duration, List<String> nonExistingUsers});
}

/// @nodoc
class _$UnmuteUsersResponseCopyWithImpl<$Res> implements $UnmuteUsersResponseCopyWith<$Res> {
  _$UnmuteUsersResponseCopyWithImpl(this._self, this._then);

  final UnmuteUsersResponse _self;
  final $Res Function(UnmuteUsersResponse) _then;

  /// Create a copy of UnmuteUsersResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? nonExistingUsers = null}) {
    return _then(
      UnmuteUsersResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        nonExistingUsers: null == nonExistingUsers
            ? _self.nonExistingUsers
            : nonExistingUsers // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}
