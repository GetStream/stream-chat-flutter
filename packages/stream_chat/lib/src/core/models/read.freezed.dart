// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'read.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Read {
  /// Create a copy of Read
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReadCopyWith<Read> get copyWith => _$ReadCopyWithImpl<Read>(this as Read, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Read;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Read &&
            (identical(other.lastRead, _this.lastRead) || other.lastRead == _this.lastRead) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.unreadMessages, _this.unreadMessages) || other.unreadMessages == _this.unreadMessages) &&
            (identical(other.lastReadMessageId, _this.lastReadMessageId) ||
                other.lastReadMessageId == _this.lastReadMessageId) &&
            (identical(other.lastDeliveredAt, _this.lastDeliveredAt) ||
                other.lastDeliveredAt == _this.lastDeliveredAt) &&
            (identical(
                  other.lastDeliveredMessageId,
                  _this.lastDeliveredMessageId,
                ) ||
                other.lastDeliveredMessageId == _this.lastDeliveredMessageId));
  }

  @override
  int get hashCode {
    final _this = this as Read;
    return Object.hash(
      runtimeType,
      _this.lastRead,
      _this.user,
      _this.unreadMessages,
      _this.lastReadMessageId,
      _this.lastDeliveredAt,
      _this.lastDeliveredMessageId,
    );
  }

  @override
  String toString() {
    final _this = this as Read;
    return 'Read(lastRead: ${_this.lastRead}, user: ${_this.user}, unreadMessages: ${_this.unreadMessages}, lastReadMessageId: ${_this.lastReadMessageId}, lastDeliveredAt: ${_this.lastDeliveredAt}, lastDeliveredMessageId: ${_this.lastDeliveredMessageId})';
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
