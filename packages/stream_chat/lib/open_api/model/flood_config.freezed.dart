// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flood_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FloodConfig {
  @override
  bool operator ==(Object other) {
    final _this = this as FloodConfig;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FloodConfig &&
            const DeepCollectionEquality().equals(
              other.allowlist,
              _this.allowlist,
            ) &&
            (identical(other.identical_, _this.identical_) || other.identical_ == _this.identical_) &&
            (identical(other.similar, _this.similar) || other.similar == _this.similar));
  }

  @override
  int get hashCode {
    final _this = this as FloodConfig;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.allowlist),
      _this.identical_,
      _this.similar,
    );
  }

  @override
  String toString() {
    final _this = this as FloodConfig;
    return 'FloodConfig(allowlist: ${_this.allowlist}, identical_: ${_this.identical_}, similar: ${_this.similar})';
  }
}
