// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'aws_rekognition_rule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AWSRekognitionRule {
  @override
  bool operator ==(Object other) {
    final _this = this as AWSRekognitionRule;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AWSRekognitionRule &&
            (identical(other.action, _this.action) || other.action == _this.action) &&
            (identical(other.label, _this.label) || other.label == _this.label) &&
            (identical(other.minConfidence, _this.minConfidence) || other.minConfidence == _this.minConfidence) &&
            const DeepCollectionEquality().equals(
              other.subclassifications,
              _this.subclassifications,
            ));
  }

  @override
  int get hashCode {
    final _this = this as AWSRekognitionRule;
    return Object.hash(
      runtimeType,
      _this.action,
      _this.label,
      _this.minConfidence,
      const DeepCollectionEquality().hash(_this.subclassifications),
    );
  }

  @override
  String toString() {
    final _this = this as AWSRekognitionRule;
    return 'AWSRekognitionRule(action: ${_this.action}, label: ${_this.label}, minConfidence: ${_this.minConfidence}, subclassifications: ${_this.subclassifications})';
  }
}
