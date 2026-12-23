// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'events.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HealthCheckEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as HealthCheckEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HealthCheckEvent &&
            (identical(other.connectionId, _this.connectionId) || other.connectionId == _this.connectionId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as HealthCheckEvent;
    return Object.hash(runtimeType, _this.connectionId);
  }

  @override
  String toString() {
    final _this = this as HealthCheckEvent;
    return 'HealthCheckEvent(connectionId: ${_this.connectionId})';
  }
}

/// @nodoc
mixin _$ConnectionErrorEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ConnectionErrorEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ConnectionErrorEvent &&
            (identical(other.error, _this.error) || other.error == _this.error));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ConnectionErrorEvent;
    return Object.hash(runtimeType, _this.error);
  }

  @override
  String toString() {
    final _this = this as ConnectionErrorEvent;
    return 'ConnectionErrorEvent(error: ${_this.error})';
  }
}
