// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheduled_messages_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScheduledMessagesQuery {
  /// Create a copy of ScheduledMessagesQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ScheduledMessagesQueryCopyWith<ScheduledMessagesQuery> get copyWith =>
      _$ScheduledMessagesQueryCopyWithImpl<ScheduledMessagesQuery>(
        this as ScheduledMessagesQuery,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ScheduledMessagesQuery;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduledMessagesQuery &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            const DeepCollectionEquality().equals(
              other.statuses,
              _this.statuses,
            ) &&
            (identical(other.limit, _this.limit) || other.limit == _this.limit) &&
            (identical(other.next, _this.next) || other.next == _this.next));
  }

  @override
  int get hashCode {
    final _this = this as ScheduledMessagesQuery;
    return Object.hash(
      runtimeType,
      _this.cid,
      const DeepCollectionEquality().hash(_this.statuses),
      _this.limit,
      _this.next,
    );
  }

  @override
  String toString() {
    final _this = this as ScheduledMessagesQuery;
    return 'ScheduledMessagesQuery(cid: ${_this.cid}, statuses: ${_this.statuses}, limit: ${_this.limit}, next: ${_this.next})';
  }
}

/// @nodoc
abstract mixin class $ScheduledMessagesQueryCopyWith<$Res> {
  factory $ScheduledMessagesQueryCopyWith(
    ScheduledMessagesQuery value,
    $Res Function(ScheduledMessagesQuery) _then,
  ) = _$ScheduledMessagesQueryCopyWithImpl;
  @useResult
  $Res call({
    String? cid,
    List<ScheduledMessageStatus>? statuses,
    int? limit,
    String? next,
  });
}

/// @nodoc
class _$ScheduledMessagesQueryCopyWithImpl<$Res> implements $ScheduledMessagesQueryCopyWith<$Res> {
  _$ScheduledMessagesQueryCopyWithImpl(this._self, this._then);

  final ScheduledMessagesQuery _self;
  final $Res Function(ScheduledMessagesQuery) _then;

  /// Create a copy of ScheduledMessagesQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cid = freezed,
    Object? statuses = freezed,
    Object? limit = freezed,
    Object? next = freezed,
  }) {
    return _then(
      ScheduledMessagesQuery(
        cid: freezed == cid
            ? _self.cid
            : cid // ignore: cast_nullable_to_non_nullable
                  as String?,
        statuses: freezed == statuses
            ? _self.statuses
            : statuses // ignore: cast_nullable_to_non_nullable
                  as List<ScheduledMessageStatus>?,
        limit: freezed == limit
            ? _self.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as int?,
        next: freezed == next
            ? _self.next
            : next // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
