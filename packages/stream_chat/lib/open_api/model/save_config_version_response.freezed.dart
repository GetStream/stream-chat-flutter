// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'save_config_version_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SaveConfigVersionResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as SaveConfigVersionResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SaveConfigVersionResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.publishedVersion, _this.publishedVersion) ||
                other.publishedVersion == _this.publishedVersion) &&
            (identical(other.version, _this.version) || other.version == _this.version));
  }

  @override
  int get hashCode {
    final _this = this as SaveConfigVersionResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      _this.publishedVersion,
      _this.version,
    );
  }

  @override
  String toString() {
    final _this = this as SaveConfigVersionResponse;
    return 'SaveConfigVersionResponse(duration: ${_this.duration}, publishedVersion: ${_this.publishedVersion}, version: ${_this.version})';
  }
}
