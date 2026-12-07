// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_own_mark_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatOwnMarkResponse {
  DateTime get createdAt;
  String get type;

  /// Create a copy of ChatOwnMarkResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChatOwnMarkResponseCopyWith<ChatOwnMarkResponse> get copyWith =>
      _$ChatOwnMarkResponseCopyWithImpl<ChatOwnMarkResponse>(
        this as ChatOwnMarkResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatOwnMarkResponse &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(runtimeType, createdAt, type);

  @override
  String toString() {
    return 'ChatOwnMarkResponse(createdAt: $createdAt, type: $type)';
  }
}

/// @nodoc
abstract mixin class $ChatOwnMarkResponseCopyWith<$Res> {
  factory $ChatOwnMarkResponseCopyWith(
    ChatOwnMarkResponse value,
    $Res Function(ChatOwnMarkResponse) _then,
  ) = _$ChatOwnMarkResponseCopyWithImpl;
  @useResult
  $Res call({DateTime createdAt, String type});
}

/// @nodoc
class _$ChatOwnMarkResponseCopyWithImpl<$Res> implements $ChatOwnMarkResponseCopyWith<$Res> {
  _$ChatOwnMarkResponseCopyWithImpl(this._self, this._then);

  final ChatOwnMarkResponse _self;
  final $Res Function(ChatOwnMarkResponse) _then;

  /// Create a copy of ChatOwnMarkResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? createdAt = null, Object? type = null}) {
    return _then(
      ChatOwnMarkResponse(
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}
