// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flood_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FloodConfig {
  List<String>? get allowlist;
  FloodIdenticalConfig? get identical_;
  FloodSimilarConfig? get similar;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FloodConfig &&
            const DeepCollectionEquality().equals(other.allowlist, allowlist) &&
            (identical(other.identical_, identical_) || other.identical_ == identical_) &&
            (identical(other.similar, similar) || other.similar == similar));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(allowlist),
    identical_,
    similar,
  );

  @override
  String toString() {
    return 'FloodConfig(allowlist: $allowlist, identical_: $identical_, similar: $similar)';
  }
}
