// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_mark_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageMarkResponse {
  DateTime get createdAt;
  String get messageId;
  String get type;
  String get userId;

  /// Create a copy of MessageMarkResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageMarkResponseCopyWith<MessageMarkResponse> get copyWith =>
      _$MessageMarkResponseCopyWithImpl<MessageMarkResponse>(
        this as MessageMarkResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageMarkResponse &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.messageId, messageId) || other.messageId == messageId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, createdAt, messageId, type, userId);

  @override
  String toString() {
    return 'MessageMarkResponse(createdAt: $createdAt, messageId: $messageId, type: $type, userId: $userId)';
  }
}

/// @nodoc
abstract mixin class $MessageMarkResponseCopyWith<$Res> {
  factory $MessageMarkResponseCopyWith(
    MessageMarkResponse value,
    $Res Function(MessageMarkResponse) _then,
  ) = _$MessageMarkResponseCopyWithImpl;
  @useResult
  $Res call({DateTime createdAt, String messageId, String type, String userId});
}

/// @nodoc
class _$MessageMarkResponseCopyWithImpl<$Res> implements $MessageMarkResponseCopyWith<$Res> {
  _$MessageMarkResponseCopyWithImpl(this._self, this._then);

  final MessageMarkResponse _self;
  final $Res Function(MessageMarkResponse) _then;

  /// Create a copy of MessageMarkResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createdAt = null,
    Object? messageId = null,
    Object? type = null,
    Object? userId = null,
  }) {
    return _then(
      MessageMarkResponse(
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
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}
