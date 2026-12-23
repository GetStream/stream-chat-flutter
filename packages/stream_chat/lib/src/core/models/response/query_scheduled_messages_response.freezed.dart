// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_scheduled_messages_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryScheduledMessagesResponse {
  /// Create a copy of QueryScheduledMessagesResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QueryScheduledMessagesResponseCopyWith<QueryScheduledMessagesResponse> get copyWith =>
      _$QueryScheduledMessagesResponseCopyWithImpl<QueryScheduledMessagesResponse>(
        this as QueryScheduledMessagesResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as QueryScheduledMessagesResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryScheduledMessagesResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            const DeepCollectionEquality().equals(
              other.scheduledMessages,
              _this.scheduledMessages,
            ) &&
            (identical(other.next, _this.next) || other.next == _this.next));
  }

  @override
  int get hashCode {
    final _this = this as QueryScheduledMessagesResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      const DeepCollectionEquality().hash(_this.scheduledMessages),
      _this.next,
    );
  }

  @override
  String toString() {
    final _this = this as QueryScheduledMessagesResponse;
    return 'QueryScheduledMessagesResponse(duration: ${_this.duration}, scheduledMessages: ${_this.scheduledMessages}, next: ${_this.next})';
  }
}

/// @nodoc
abstract mixin class $QueryScheduledMessagesResponseCopyWith<$Res> {
  factory $QueryScheduledMessagesResponseCopyWith(
    QueryScheduledMessagesResponse value,
    $Res Function(QueryScheduledMessagesResponse) _then,
  ) = _$QueryScheduledMessagesResponseCopyWithImpl;
  @useResult
  $Res call({
    String duration,
    List<ScheduledMessage> scheduledMessages,
    String? next,
  });
}

/// @nodoc
class _$QueryScheduledMessagesResponseCopyWithImpl<$Res> implements $QueryScheduledMessagesResponseCopyWith<$Res> {
  _$QueryScheduledMessagesResponseCopyWithImpl(this._self, this._then);

  final QueryScheduledMessagesResponse _self;
  final $Res Function(QueryScheduledMessagesResponse) _then;

  /// Create a copy of QueryScheduledMessagesResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
    Object? scheduledMessages = null,
    Object? next = freezed,
  }) {
    return _then(
      QueryScheduledMessagesResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduledMessages: null == scheduledMessages
            ? _self.scheduledMessages
            : scheduledMessages // ignore: cast_nullable_to_non_nullable
                  as List<ScheduledMessage>,
        next: freezed == next
            ? _self.next
            : next // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
