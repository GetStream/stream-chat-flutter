// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_block_list_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateBlockListRequest {
  bool? get isConfusableFoldingEnabled;
  bool? get isLeetCheckEnabled;
  bool? get isPluralCheckEnabled;
  bool? get isSubstringMatchingEnabled;
  String? get team;
  bool? get validate;
  List<String>? get words;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateBlockListRequest &&
            (identical(
                  other.isConfusableFoldingEnabled,
                  isConfusableFoldingEnabled,
                ) ||
                other.isConfusableFoldingEnabled == isConfusableFoldingEnabled) &&
            (identical(other.isLeetCheckEnabled, isLeetCheckEnabled) ||
                other.isLeetCheckEnabled == isLeetCheckEnabled) &&
            (identical(other.isPluralCheckEnabled, isPluralCheckEnabled) ||
                other.isPluralCheckEnabled == isPluralCheckEnabled) &&
            (identical(
                  other.isSubstringMatchingEnabled,
                  isSubstringMatchingEnabled,
                ) ||
                other.isSubstringMatchingEnabled == isSubstringMatchingEnabled) &&
            (identical(other.team, team) || other.team == team) &&
            (identical(other.validate, validate) || other.validate == validate) &&
            const DeepCollectionEquality().equals(other.words, words));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    isConfusableFoldingEnabled,
    isLeetCheckEnabled,
    isPluralCheckEnabled,
    isSubstringMatchingEnabled,
    team,
    validate,
    const DeepCollectionEquality().hash(words),
  );

  @override
  String toString() {
    return 'UpdateBlockListRequest(isConfusableFoldingEnabled: $isConfusableFoldingEnabled, isLeetCheckEnabled: $isLeetCheckEnabled, isPluralCheckEnabled: $isPluralCheckEnabled, isSubstringMatchingEnabled: $isSubstringMatchingEnabled, team: $team, validate: $validate, words: $words)';
  }
}
