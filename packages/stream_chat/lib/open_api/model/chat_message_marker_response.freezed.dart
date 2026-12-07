// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_message_marker_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatMessageMarkerResponse {
  DateTime get createdAt;
  String get userId;

  /// Create a copy of ChatMessageMarkerResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChatMessageMarkerResponseCopyWith<ChatMessageMarkerResponse> get copyWith =>
      _$ChatMessageMarkerResponseCopyWithImpl<ChatMessageMarkerResponse>(
        this as ChatMessageMarkerResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatMessageMarkerResponse &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, createdAt, userId);

  @override
  String toString() {
    return 'ChatMessageMarkerResponse(createdAt: $createdAt, userId: $userId)';
  }
}

/// @nodoc
abstract mixin class $ChatMessageMarkerResponseCopyWith<$Res> {
  factory $ChatMessageMarkerResponseCopyWith(
    ChatMessageMarkerResponse value,
    $Res Function(ChatMessageMarkerResponse) _then,
  ) = _$ChatMessageMarkerResponseCopyWithImpl;
  @useResult
  $Res call({DateTime createdAt, String userId});
}

/// @nodoc
class _$ChatMessageMarkerResponseCopyWithImpl<$Res> implements $ChatMessageMarkerResponseCopyWith<$Res> {
  _$ChatMessageMarkerResponseCopyWithImpl(this._self, this._then);

  final ChatMessageMarkerResponse _self;
  final $Res Function(ChatMessageMarkerResponse) _then;

  /// Create a copy of ChatMessageMarkerResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? createdAt = null, Object? userId = null}) {
    return _then(
      ChatMessageMarkerResponse(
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
