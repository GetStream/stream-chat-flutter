// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_input_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelInputRequest {
  bool? get autoTranslationEnabled;
  String? get autoTranslationLanguage;
  ConfigOverridesRequest? get configOverrides;
  UserRequest? get createdBy;
  Map<String, Object?>? get custom;
  bool? get disabled;
  bool? get frozen;
  List<ChannelMemberRequest>? get invites;
  List<ChannelMemberRequest>? get members;
  String? get team;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelInputRequest &&
            (identical(other.autoTranslationEnabled, autoTranslationEnabled) ||
                other.autoTranslationEnabled == autoTranslationEnabled) &&
            (identical(
                  other.autoTranslationLanguage,
                  autoTranslationLanguage,
                ) ||
                other.autoTranslationLanguage == autoTranslationLanguage) &&
            (identical(other.configOverrides, configOverrides) || other.configOverrides == configOverrides) &&
            (identical(other.createdBy, createdBy) || other.createdBy == createdBy) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.disabled, disabled) || other.disabled == disabled) &&
            (identical(other.frozen, frozen) || other.frozen == frozen) &&
            const DeepCollectionEquality().equals(other.invites, invites) &&
            const DeepCollectionEquality().equals(other.members, members) &&
            (identical(other.team, team) || other.team == team));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    autoTranslationEnabled,
    autoTranslationLanguage,
    configOverrides,
    createdBy,
    const DeepCollectionEquality().hash(custom),
    disabled,
    frozen,
    const DeepCollectionEquality().hash(invites),
    const DeepCollectionEquality().hash(members),
    team,
  );

  @override
  String toString() {
    return 'ChannelInputRequest(autoTranslationEnabled: $autoTranslationEnabled, autoTranslationLanguage: $autoTranslationLanguage, configOverrides: $configOverrides, createdBy: $createdBy, custom: $custom, disabled: $disabled, frozen: $frozen, invites: $invites, members: $members, team: $team)';
  }
}
