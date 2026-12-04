// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_marker_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageMarkerResponse {
  DateTime get createdAt;
  String get userId;

  /// Create a copy of MessageMarkerResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageMarkerResponseCopyWith<MessageMarkerResponse> get copyWith =>
      _$MessageMarkerResponseCopyWithImpl<MessageMarkerResponse>(
        this as MessageMarkerResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageMarkerResponse &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, createdAt, userId);

  @override
  String toString() {
    return 'MessageMarkerResponse(createdAt: $createdAt, userId: $userId)';
  }
}

/// @nodoc
abstract mixin class $MessageMarkerResponseCopyWith<$Res> {
  factory $MessageMarkerResponseCopyWith(
    MessageMarkerResponse value,
    $Res Function(MessageMarkerResponse) _then,
  ) = _$MessageMarkerResponseCopyWithImpl;
  @useResult
  $Res call({DateTime createdAt, String userId});
}

/// @nodoc
class _$MessageMarkerResponseCopyWithImpl<$Res> implements $MessageMarkerResponseCopyWith<$Res> {
  _$MessageMarkerResponseCopyWithImpl(this._self, this._then);

  final MessageMarkerResponse _self;
  final $Res Function(MessageMarkerResponse) _then;

  /// Create a copy of MessageMarkerResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? createdAt = null, Object? userId = null}) {
    return _then(
      MessageMarkerResponse(
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}
