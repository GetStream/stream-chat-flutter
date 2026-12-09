// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'read.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Read {
  DateTime get lastRead;
  User get user;
  int get unreadMessages;
  String? get lastReadMessageId;
  DateTime? get lastDeliveredAt;
  String? get lastDeliveredMessageId;

  /// Create a copy of Read
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReadCopyWith<Read> get copyWith => _$ReadCopyWithImpl<Read>(this as Read, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Read &&
            (identical(other.lastRead, lastRead) || other.lastRead == lastRead) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.unreadMessages, unreadMessages) || other.unreadMessages == unreadMessages) &&
            (identical(other.lastReadMessageId, lastReadMessageId) || other.lastReadMessageId == lastReadMessageId) &&
            (identical(other.lastDeliveredAt, lastDeliveredAt) || other.lastDeliveredAt == lastDeliveredAt) &&
            (identical(other.lastDeliveredMessageId, lastDeliveredMessageId) ||
                other.lastDeliveredMessageId == lastDeliveredMessageId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    lastRead,
    user,
    unreadMessages,
    lastReadMessageId,
    lastDeliveredAt,
    lastDeliveredMessageId,
  );

  @override
  String toString() {
    return 'Read(lastRead: $lastRead, user: $user, unreadMessages: $unreadMessages, lastReadMessageId: $lastReadMessageId, lastDeliveredAt: $lastDeliveredAt, lastDeliveredMessageId: $lastDeliveredMessageId)';
  }
}

/// @nodoc
abstract mixin class $ReadCopyWith<$Res> {
  factory $ReadCopyWith(Read value, $Res Function(Read) _then) = _$ReadCopyWithImpl;
  @useResult
  $Res call({
    DateTime lastRead,
    User user,
    String? lastReadMessageId,
    int? unreadMessages,
    DateTime? lastDeliveredAt,
    String? lastDeliveredMessageId,
  });
}

/// @nodoc
class _$ReadCopyWithImpl<$Res> implements $ReadCopyWith<$Res> {
  _$ReadCopyWithImpl(this._self, this._then);

  final Read _self;
  final $Res Function(Read) _then;

  /// Create a copy of Read
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lastRead = null,
    Object? user = null,
    Object? lastReadMessageId = freezed,
    Object? unreadMessages = freezed,
    Object? lastDeliveredAt = freezed,
    Object? lastDeliveredMessageId = freezed,
  }) {
    return _then(
      Read(
        lastRead: null == lastRead
            ? _self.lastRead
            : lastRead // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        user: null == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User,
        lastReadMessageId: freezed == lastReadMessageId
            ? _self.lastReadMessageId
            : lastReadMessageId // ignore: cast_nullable_to_non_nullable
                  as String?,
        unreadMessages: freezed == unreadMessages
            ? _self.unreadMessages!
            : unreadMessages // ignore: cast_nullable_to_non_nullable
                  as int?,
        lastDeliveredAt: freezed == lastDeliveredAt
            ? _self.lastDeliveredAt
            : lastDeliveredAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        lastDeliveredMessageId: freezed == lastDeliveredMessageId
            ? _self.lastDeliveredMessageId
            : lastDeliveredMessageId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
