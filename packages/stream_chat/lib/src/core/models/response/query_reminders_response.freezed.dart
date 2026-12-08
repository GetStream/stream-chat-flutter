// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_reminders_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryRemindersResponse {
  /// Create a copy of QueryRemindersResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QueryRemindersResponseCopyWith<QueryRemindersResponse> get copyWith =>
      _$QueryRemindersResponseCopyWithImpl<QueryRemindersResponse>(
        this as QueryRemindersResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as QueryRemindersResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryRemindersResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            const DeepCollectionEquality().equals(
              other.reminders,
              _this.reminders,
            ) &&
            (identical(other.next, _this.next) || other.next == _this.next) &&
            (identical(other.prev, _this.prev) || other.prev == _this.prev));
  }

  @override
  int get hashCode {
    final _this = this as QueryRemindersResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      const DeepCollectionEquality().hash(_this.reminders),
      _this.next,
      _this.prev,
    );
  }

  @override
  String toString() {
    final _this = this as QueryRemindersResponse;
    return 'QueryRemindersResponse(duration: ${_this.duration}, reminders: ${_this.reminders}, next: ${_this.next}, prev: ${_this.prev})';
  }
}

/// @nodoc
abstract mixin class $QueryRemindersResponseCopyWith<$Res> {
  factory $QueryRemindersResponseCopyWith(
    QueryRemindersResponse value,
    $Res Function(QueryRemindersResponse) _then,
  ) = _$QueryRemindersResponseCopyWithImpl;
  @useResult
  $Res call({
    String duration,
    List<MessageReminder> reminders,
    String? next,
    String? prev,
  });
}

/// @nodoc
class _$QueryRemindersResponseCopyWithImpl<$Res> implements $QueryRemindersResponseCopyWith<$Res> {
  _$QueryRemindersResponseCopyWithImpl(this._self, this._then);

  final QueryRemindersResponse _self;
  final $Res Function(QueryRemindersResponse) _then;

  /// Create a copy of QueryRemindersResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
    Object? reminders = null,
    Object? next = freezed,
    Object? prev = freezed,
  }) {
    return _then(
      QueryRemindersResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        reminders: null == reminders
            ? _self.reminders
            : reminders // ignore: cast_nullable_to_non_nullable
                  as List<MessageReminder>,
        next: freezed == next
            ? _self.next
            : next // ignore: cast_nullable_to_non_nullable
                  as String?,
        prev: freezed == prev
            ? _self.prev
            : prev // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
