// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'block_list_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BlockListResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as BlockListResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BlockListResponse &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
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
            (identical(other.ownerUserId, _this.ownerUserId) || other.ownerUserId == _this.ownerUserId) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            const DeepCollectionEquality().equals(other.words, _this.words));
  }

  @override
  int get hashCode {
    final _this = this as BlockListResponse;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      _this.id,
      _this.isConfusableFoldingEnabled,
      _this.isLeetCheckEnabled,
      _this.isPluralCheckEnabled,
      _this.isSubstringMatchingEnabled,
      _this.name,
      _this.ownerUserId,
      _this.team,
      _this.type,
      _this.updatedAt,
      const DeepCollectionEquality().hash(_this.words),
    );
  }

  @override
  String toString() {
    final _this = this as BlockListResponse;
    return 'BlockListResponse(createdAt: ${_this.createdAt}, id: ${_this.id}, isConfusableFoldingEnabled: ${_this.isConfusableFoldingEnabled}, isLeetCheckEnabled: ${_this.isLeetCheckEnabled}, isPluralCheckEnabled: ${_this.isPluralCheckEnabled}, isSubstringMatchingEnabled: ${_this.isSubstringMatchingEnabled}, name: ${_this.name}, ownerUserId: ${_this.ownerUserId}, team: ${_this.team}, type: ${_this.type}, updatedAt: ${_this.updatedAt}, words: ${_this.words})';
  }
}
