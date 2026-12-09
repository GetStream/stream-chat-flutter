// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_mark.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageMark {
  MessageMarkType get type;
  String get messageId;
  String get userId;
  User? get user;
  DateTime get createdAt;

  /// Create a copy of MessageMark
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageMarkCopyWith<MessageMark> get copyWith =>
      _$MessageMarkCopyWithImpl<MessageMark>(this as MessageMark, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageMark &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.messageId, messageId) || other.messageId == messageId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt));
  }

  @override
  int get hashCode => Object.hash(runtimeType, type, messageId, userId, user, createdAt);

  @override
  String toString() {
    return 'MessageMark(type: $type, messageId: $messageId, userId: $userId, user: $user, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $MessageMarkCopyWith<$Res> {
  factory $MessageMarkCopyWith(
    MessageMark value,
    $Res Function(MessageMark) _then,
  ) = _$MessageMarkCopyWithImpl;
  @useResult
  $Res call({
    MessageMarkType type,
    String messageId,
    String userId,
    User? user,
    DateTime createdAt,
  });
}

/// @nodoc
class _$MessageMarkCopyWithImpl<$Res> implements $MessageMarkCopyWith<$Res> {
  _$MessageMarkCopyWithImpl(this._self, this._then);

  final MessageMark _self;
  final $Res Function(MessageMark) _then;

  /// Create a copy of MessageMark
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? messageId = null,
    Object? userId = null,
    Object? user = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      MessageMark(
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as MessageMarkType,
        messageId: null == messageId
            ? _self.messageId
            : messageId // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        user: freezed == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User?,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}
