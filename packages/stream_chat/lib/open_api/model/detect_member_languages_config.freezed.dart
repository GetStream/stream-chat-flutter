// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'detect_member_languages_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DetectMemberLanguagesConfig {
  int? get maxLanguages;
  int? get minMemberShare;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DetectMemberLanguagesConfig &&
            (identical(other.maxLanguages, maxLanguages) || other.maxLanguages == maxLanguages) &&
            (identical(other.minMemberShare, minMemberShare) || other.minMemberShare == minMemberShare));
  }

  @override
  int get hashCode => Object.hash(runtimeType, maxLanguages, minMemberShare);

  @override
  String toString() {
    return 'DetectMemberLanguagesConfig(maxLanguages: $maxLanguages, minMemberShare: $minMemberShare)';
  }
}
