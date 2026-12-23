// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'block_user_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BlockUserResponse {
  /// Create a copy of BlockUserResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BlockUserResponseCopyWith<BlockUserResponse> get copyWith => _$BlockUserResponseCopyWithImpl<BlockUserResponse>(
    this as BlockUserResponse,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as BlockUserResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BlockUserResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.blockedByUserId, _this.blockedByUserId) ||
                other.blockedByUserId == _this.blockedByUserId) &&
            (identical(other.blockedUserId, _this.blockedUserId) || other.blockedUserId == _this.blockedUserId) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
  }

  @override
  int get hashCode {
    final _this = this as BlockUserResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      _this.blockedByUserId,
      _this.blockedUserId,
      _this.createdAt,
    );
  }

  @override
  String toString() {
    final _this = this as BlockUserResponse;
    return 'BlockUserResponse(duration: ${_this.duration}, blockedByUserId: ${_this.blockedByUserId}, blockedUserId: ${_this.blockedUserId}, createdAt: ${_this.createdAt})';
  }
}

/// @nodoc
abstract mixin class $BlockUserResponseCopyWith<$Res> {
  factory $BlockUserResponseCopyWith(
    BlockUserResponse value,
    $Res Function(BlockUserResponse) _then,
  ) = _$BlockUserResponseCopyWithImpl;
  @useResult
  $Res call({
    String duration,
    String blockedByUserId,
    String blockedUserId,
    DateTime createdAt,
  });
}

/// @nodoc
class _$BlockUserResponseCopyWithImpl<$Res> implements $BlockUserResponseCopyWith<$Res> {
  _$BlockUserResponseCopyWithImpl(this._self, this._then);

  final BlockUserResponse _self;
  final $Res Function(BlockUserResponse) _then;

  /// Create a copy of BlockUserResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
    Object? blockedByUserId = null,
    Object? blockedUserId = null,
    Object? createdAt = null,
  }) {
    return _then(
      BlockUserResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        blockedByUserId: null == blockedByUserId
            ? _self.blockedByUserId
            : blockedByUserId // ignore: cast_nullable_to_non_nullable
                  as String,
        blockedUserId: null == blockedUserId
            ? _self.blockedUserId
            : blockedUserId // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}
