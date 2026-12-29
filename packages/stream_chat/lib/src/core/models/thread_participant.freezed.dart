// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'thread_participant.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ThreadParticipant {
  /// Create a copy of ThreadParticipant
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ThreadParticipantCopyWith<ThreadParticipant> get copyWith => _$ThreadParticipantCopyWithImpl<ThreadParticipant>(
    this as ThreadParticipant,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as ThreadParticipant;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ThreadParticipant &&
            (identical(other.channelCid, _this.channelCid) || other.channelCid == _this.channelCid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.lastReadAt, _this.lastReadAt) || other.lastReadAt == _this.lastReadAt) &&
            (identical(other.lastThreadMessageAt, _this.lastThreadMessageAt) ||
                other.lastThreadMessageAt == _this.lastThreadMessageAt) &&
            (identical(other.leftThreadAt, _this.leftThreadAt) || other.leftThreadAt == _this.leftThreadAt) &&
            (identical(other.threadId, _this.threadId) || other.threadId == _this.threadId) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ThreadParticipant;
    return Object.hash(
      runtimeType,
      _this.channelCid,
      _this.createdAt,
      _this.lastReadAt,
      _this.lastThreadMessageAt,
      _this.leftThreadAt,
      _this.threadId,
      _this.userId,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ThreadParticipant;
    return 'ThreadParticipant(channelCid: ${_this.channelCid}, createdAt: ${_this.createdAt}, lastReadAt: ${_this.lastReadAt}, lastThreadMessageAt: ${_this.lastThreadMessageAt}, leftThreadAt: ${_this.leftThreadAt}, threadId: ${_this.threadId}, userId: ${_this.userId}, user: ${_this.user})';
  }
}

/// @nodoc
abstract mixin class $ThreadParticipantCopyWith<$Res> {
  factory $ThreadParticipantCopyWith(
    ThreadParticipant value,
    $Res Function(ThreadParticipant) _then,
  ) = _$ThreadParticipantCopyWithImpl;
  @useResult
  $Res call({
    String channelCid,
    DateTime createdAt,
    DateTime lastReadAt,
    DateTime? lastThreadMessageAt,
    DateTime? leftThreadAt,
    String? threadId,
    String? userId,
    User? user,
  });
}

/// @nodoc
class _$ThreadParticipantCopyWithImpl<$Res> implements $ThreadParticipantCopyWith<$Res> {
  _$ThreadParticipantCopyWithImpl(this._self, this._then);

  final ThreadParticipant _self;
  final $Res Function(ThreadParticipant) _then;

  /// Create a copy of ThreadParticipant
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? channelCid = null,
    Object? createdAt = null,
    Object? lastReadAt = null,
    Object? lastThreadMessageAt = freezed,
    Object? leftThreadAt = freezed,
    Object? threadId = freezed,
    Object? userId = freezed,
    Object? user = freezed,
  }) {
    return _then(
      ThreadParticipant(
        channelCid: null == channelCid
            ? _self.channelCid
            : channelCid // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        lastReadAt: null == lastReadAt
            ? _self.lastReadAt
            : lastReadAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        lastThreadMessageAt: freezed == lastThreadMessageAt
            ? _self.lastThreadMessageAt
            : lastThreadMessageAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        leftThreadAt: freezed == leftThreadAt
            ? _self.leftThreadAt
            : leftThreadAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        threadId: freezed == threadId
            ? _self.threadId
            : threadId // ignore: cast_nullable_to_non_nullable
                  as String?,
        userId: freezed == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String?,
        user: freezed == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User?,
      ),
    );
  }
}
