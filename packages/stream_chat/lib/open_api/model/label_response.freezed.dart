// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'label_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LabelResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as LabelResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LabelResponse &&
            const DeepCollectionEquality().equals(
              other.harmLabels,
              _this.harmLabels,
            ) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            const DeepCollectionEquality().equals(
              other.phraseListIds,
              _this.phraseListIds,
            ));
  }

  @override
  int get hashCode {
    final _this = this as LabelResponse;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.harmLabels),
      _this.name,
      const DeepCollectionEquality().hash(_this.phraseListIds),
    );
  }

  @override
  String toString() {
    final _this = this as LabelResponse;
    return 'LabelResponse(harmLabels: ${_this.harmLabels}, name: ${_this.name}, phraseListIds: ${_this.phraseListIds})';
  }
}
