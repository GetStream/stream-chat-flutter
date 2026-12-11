// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_block_list_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateBlockListRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as CreateBlockListRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateBlockListRequest &&
            (identical(
                  other.isConfusableFoldingEnabled,
                  _this.isConfusableFoldingEnabled,
                ) ||
                other.isConfusableFoldingEnabled == _this.isConfusableFoldingEnabled) &&
            (identical(other.isLeetCheckEnabled, _this.isLeetCheckEnabled) ||
                other.isLeetCheckEnabled == _this.isLeetCheckEnabled) &&
            (identical(
                  other.isPluralCheckEnabled,
                  _this.isPluralCheckEnabled,
                ) ||
                other.isPluralCheckEnabled == _this.isPluralCheckEnabled) &&
            (identical(
                  other.isSubstringMatchingEnabled,
                  _this.isSubstringMatchingEnabled,
                ) ||
                other.isSubstringMatchingEnabled == _this.isSubstringMatchingEnabled) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.validate, _this.validate) || other.validate == _this.validate) &&
            const DeepCollectionEquality().equals(other.words, _this.words));
  }

  @override
  int get hashCode {
    final _this = this as CreateBlockListRequest;
    return Object.hash(
      runtimeType,
      _this.isConfusableFoldingEnabled,
      _this.isLeetCheckEnabled,
      _this.isPluralCheckEnabled,
      _this.isSubstringMatchingEnabled,
      _this.name,
      _this.team,
      _this.type,
      _this.validate,
      const DeepCollectionEquality().hash(_this.words),
    );
  }

  @override
  String toString() {
    final _this = this as CreateBlockListRequest;
    return 'CreateBlockListRequest(isConfusableFoldingEnabled: ${_this.isConfusableFoldingEnabled}, isLeetCheckEnabled: ${_this.isLeetCheckEnabled}, isPluralCheckEnabled: ${_this.isPluralCheckEnabled}, isSubstringMatchingEnabled: ${_this.isSubstringMatchingEnabled}, name: ${_this.name}, team: ${_this.team}, type: ${_this.type}, validate: ${_this.validate}, words: ${_this.words})';
  }
}
