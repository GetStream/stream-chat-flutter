// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_version_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigVersionResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ConfigVersionResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ConfigVersionResponse &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy) &&
            (identical(other.published, _this.published) || other.published == _this.published) &&
            (identical(other.version, _this.version) || other.version == _this.version));
  }

  @override
  int get hashCode {
    final _this = this as ConfigVersionResponse;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      _this.createdBy,
      _this.published,
      _this.version,
    );
  }

  @override
  String toString() {
    final _this = this as ConfigVersionResponse;
    return 'ConfigVersionResponse(createdAt: ${_this.createdAt}, createdBy: ${_this.createdBy}, published: ${_this.published}, version: ${_this.version})';
  }
}
