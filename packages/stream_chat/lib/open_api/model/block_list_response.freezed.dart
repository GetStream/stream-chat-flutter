// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'block_list_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BlockListResponse {
  DateTime? get createdAt;
  String? get id;
  bool get isConfusableFoldingEnabled;
  bool get isLeetCheckEnabled;
  bool get isPluralCheckEnabled;
  bool get isSubstringMatchingEnabled;
  String get name;
  String? get ownerUserId;
  String? get team;
  String get type;
  DateTime? get updatedAt;
  List<String> get words;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BlockListResponse &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.id, id) || other.id == id) &&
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
            (identical(other.name, name) || other.name == name) &&
            (identical(other.ownerUserId, ownerUserId) || other.ownerUserId == ownerUserId) &&
            (identical(other.team, team) || other.team == team) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other.words, words));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    createdAt,
    id,
    isConfusableFoldingEnabled,
    isLeetCheckEnabled,
    isPluralCheckEnabled,
    isSubstringMatchingEnabled,
    name,
    ownerUserId,
    team,
    type,
    updatedAt,
    const DeepCollectionEquality().hash(words),
  );

  @override
  String toString() {
    return 'BlockListResponse(createdAt: $createdAt, id: $id, isConfusableFoldingEnabled: $isConfusableFoldingEnabled, isLeetCheckEnabled: $isLeetCheckEnabled, isPluralCheckEnabled: $isPluralCheckEnabled, isSubstringMatchingEnabled: $isSubstringMatchingEnabled, name: $name, ownerUserId: $ownerUserId, team: $team, type: $type, updatedAt: $updatedAt, words: $words)';
  }
}
