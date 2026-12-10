// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_mark_with_user_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageMarkWithUserResponse {
  DateTime get createdAt;
  String get messageId;
  String get type;
  UserResponse get user;
  String get userId;

  /// Create a copy of MessageMarkWithUserResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageMarkWithUserResponseCopyWith<MessageMarkWithUserResponse> get copyWith =>
      _$MessageMarkWithUserResponseCopyWithImpl<MessageMarkWithUserResponse>(
        this as MessageMarkWithUserResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageMarkWithUserResponse &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.messageId, messageId) || other.messageId == messageId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, createdAt, messageId, type, user, userId);

  @override
  String toString() {
    return 'MessageMarkWithUserResponse(createdAt: $createdAt, messageId: $messageId, type: $type, user: $user, userId: $userId)';
  }
}

/// @nodoc
abstract mixin class $MessageMarkWithUserResponseCopyWith<$Res> {
  factory $MessageMarkWithUserResponseCopyWith(
    MessageMarkWithUserResponse value,
    $Res Function(MessageMarkWithUserResponse) _then,
  ) = _$MessageMarkWithUserResponseCopyWithImpl;
  @useResult
  $Res call({
    DateTime createdAt,
    String messageId,
    String type,
    UserResponse user,
    String userId,
  });
}

/// @nodoc
class _$MessageMarkWithUserResponseCopyWithImpl<$Res> implements $MessageMarkWithUserResponseCopyWith<$Res> {
  _$MessageMarkWithUserResponseCopyWithImpl(this._self, this._then);

  final MessageMarkWithUserResponse _self;
  final $Res Function(MessageMarkWithUserResponse) _then;

  /// Create a copy of MessageMarkWithUserResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createdAt = null,
    Object? messageId = null,
    Object? type = null,
    Object? user = null,
    Object? userId = null,
  }) {
    return _then(
      MessageMarkWithUserResponse(
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        messageId: null == messageId
            ? _self.messageId
            : messageId // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        user: null == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as UserResponse,
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}
