// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unread_counts_thread.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnreadCountsThread {
  /// Create a copy of UnreadCountsThread
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UnreadCountsThreadCopyWith<UnreadCountsThread> get copyWith => _$UnreadCountsThreadCopyWithImpl<UnreadCountsThread>(
    this as UnreadCountsThread,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as UnreadCountsThread;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnreadCountsThread &&
            (identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount) &&
            (identical(other.lastRead, _this.lastRead) || other.lastRead == _this.lastRead) &&
            (identical(other.lastReadMessageId, _this.lastReadMessageId) ||
                other.lastReadMessageId == _this.lastReadMessageId) &&
            (identical(other.parentMessageId, _this.parentMessageId) ||
                other.parentMessageId == _this.parentMessageId));
  }

  @override
  int get hashCode {
    final _this = this as UnreadCountsThread;
    return Object.hash(
      runtimeType,
      _this.unreadCount,
      _this.lastRead,
      _this.lastReadMessageId,
      _this.parentMessageId,
    );
  }

  @override
  String toString() {
    final _this = this as UnreadCountsThread;
    return 'UnreadCountsThread(unreadCount: ${_this.unreadCount}, lastRead: ${_this.lastRead}, lastReadMessageId: ${_this.lastReadMessageId}, parentMessageId: ${_this.parentMessageId})';
  }
}

/// @nodoc
abstract mixin class $UnreadCountsThreadCopyWith<$Res> {
  factory $UnreadCountsThreadCopyWith(
    UnreadCountsThread value,
    $Res Function(UnreadCountsThread) _then,
  ) = _$UnreadCountsThreadCopyWithImpl;
  @useResult
  $Res call({
    int unreadCount,
    DateTime lastRead,
    String lastReadMessageId,
    String parentMessageId,
  });
}

/// @nodoc
class _$UnreadCountsThreadCopyWithImpl<$Res> implements $UnreadCountsThreadCopyWith<$Res> {
  _$UnreadCountsThreadCopyWithImpl(this._self, this._then);

  final UnreadCountsThread _self;
  final $Res Function(UnreadCountsThread) _then;

  /// Create a copy of UnreadCountsThread
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? unreadCount = null,
    Object? lastRead = null,
    Object? lastReadMessageId = null,
    Object? parentMessageId = null,
  }) {
    return _then(
      UnreadCountsThread(
        unreadCount: null == unreadCount
            ? _self.unreadCount
            : unreadCount // ignore: cast_nullable_to_non_nullable
                  as int,
        lastRead: null == lastRead
            ? _self.lastRead
            : lastRead // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        lastReadMessageId: null == lastReadMessageId
            ? _self.lastReadMessageId
            : lastReadMessageId // ignore: cast_nullable_to_non_nullable
                  as String,
        parentMessageId: null == parentMessageId
            ? _self.parentMessageId
            : parentMessageId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}
