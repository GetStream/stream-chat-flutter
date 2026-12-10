// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelInput {
  bool? get autoTranslationEnabled;
  String? get autoTranslationLanguage;
  ChannelConfigOverrides? get configOverrides;
  UserRequest? get createdBy;
  String? get createdById;
  Map<String, Object?>? get custom;
  bool? get disabled;
  List<String>? get filterTags;
  bool? get frozen;
  List<ChannelMemberRequest>? get invites;
  List<ChannelMemberRequest>? get members;
  String? get team;
  String? get truncatedById;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelInput &&
            (identical(other.autoTranslationEnabled, autoTranslationEnabled) ||
                other.autoTranslationEnabled == autoTranslationEnabled) &&
            (identical(
                  other.autoTranslationLanguage,
                  autoTranslationLanguage,
                ) ||
                other.autoTranslationLanguage == autoTranslationLanguage) &&
            (identical(other.configOverrides, configOverrides) || other.configOverrides == configOverrides) &&
            (identical(other.createdBy, createdBy) || other.createdBy == createdBy) &&
            (identical(other.createdById, createdById) || other.createdById == createdById) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.disabled, disabled) || other.disabled == disabled) &&
            const DeepCollectionEquality().equals(
              other.filterTags,
              filterTags,
            ) &&
            (identical(other.frozen, frozen) || other.frozen == frozen) &&
            const DeepCollectionEquality().equals(other.invites, invites) &&
            const DeepCollectionEquality().equals(other.members, members) &&
            (identical(other.team, team) || other.team == team) &&
            (identical(other.truncatedById, truncatedById) || other.truncatedById == truncatedById));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    autoTranslationEnabled,
    autoTranslationLanguage,
    configOverrides,
    createdBy,
    createdById,
    const DeepCollectionEquality().hash(custom),
    disabled,
    const DeepCollectionEquality().hash(filterTags),
    frozen,
    const DeepCollectionEquality().hash(invites),
    const DeepCollectionEquality().hash(members),
    team,
    truncatedById,
  );

  @override
  String toString() {
    return 'ChannelInput(autoTranslationEnabled: $autoTranslationEnabled, autoTranslationLanguage: $autoTranslationLanguage, configOverrides: $configOverrides, createdBy: $createdBy, createdById: $createdById, custom: $custom, disabled: $disabled, filterTags: $filterTags, frozen: $frozen, invites: $invites, members: $members, team: $team, truncatedById: $truncatedById)';
  }
}
