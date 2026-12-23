// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as SyncRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SyncRequest &&
            const DeepCollectionEquality().equals(
              other.channelCids,
              _this.channelCids,
            ) &&
            (identical(other.lastSyncAt, _this.lastSyncAt) || other.lastSyncAt == _this.lastSyncAt));
  }

  @override
  int get hashCode {
    final _this = this as SyncRequest;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.channelCids),
      _this.lastSyncAt,
    );
  }

  @override
  String toString() {
    final _this = this as SyncRequest;
    return 'SyncRequest(channelCids: ${_this.channelCids}, lastSyncAt: ${_this.lastSyncAt})';
  }
}
