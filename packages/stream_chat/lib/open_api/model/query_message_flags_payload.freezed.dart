// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_message_flags_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryMessageFlagsPayload {
  @override
  bool operator ==(Object other) {
    final _this = this as QueryMessageFlagsPayload;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryMessageFlagsPayload &&
            const DeepCollectionEquality().equals(
              other.filterConditions,
              _this.filterConditions,
            ) &&
            (identical(other.limit, _this.limit) || other.limit == _this.limit) &&
            (identical(other.offset, _this.offset) || other.offset == _this.offset) &&
            (identical(other.showDeletedMessages, _this.showDeletedMessages) ||
                other.showDeletedMessages == _this.showDeletedMessages) &&
            const DeepCollectionEquality().equals(other.sort, _this.sort));
  }

  @override
  int get hashCode {
    final _this = this as QueryMessageFlagsPayload;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.filterConditions),
      _this.limit,
      _this.offset,
      _this.showDeletedMessages,
      const DeepCollectionEquality().hash(_this.sort),
    );
  }

  @override
  String toString() {
    final _this = this as QueryMessageFlagsPayload;
    return 'QueryMessageFlagsPayload(filterConditions: ${_this.filterConditions}, limit: ${_this.limit}, offset: ${_this.offset}, showDeletedMessages: ${_this.showDeletedMessages}, sort: ${_this.sort})';
  }
}
