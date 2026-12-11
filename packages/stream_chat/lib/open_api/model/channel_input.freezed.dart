// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelInput {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelInput;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelInput &&
            (identical(
                  other.autoTranslationEnabled,
                  _this.autoTranslationEnabled,
                ) ||
                other.autoTranslationEnabled == _this.autoTranslationEnabled) &&
            (identical(
                  other.autoTranslationLanguage,
                  _this.autoTranslationLanguage,
                ) ||
                other.autoTranslationLanguage == _this.autoTranslationLanguage) &&
            (identical(other.configOverrides, _this.configOverrides) ||
                other.configOverrides == _this.configOverrides) &&
            (identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy) &&
            (identical(other.createdById, _this.createdById) || other.createdById == _this.createdById) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.disabled, _this.disabled) || other.disabled == _this.disabled) &&
            const DeepCollectionEquality().equals(
              other.filterTags,
              _this.filterTags,
            ) &&
            (identical(other.frozen, _this.frozen) || other.frozen == _this.frozen) &&
            const DeepCollectionEquality().equals(
              other.invites,
              _this.invites,
            ) &&
            const DeepCollectionEquality().equals(
              other.members,
              _this.members,
            ) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.truncatedById, _this.truncatedById) || other.truncatedById == _this.truncatedById));
  }

  @override
  int get hashCode {
    final _this = this as ChannelInput;
    return Object.hash(
      runtimeType,
      _this.autoTranslationEnabled,
      _this.autoTranslationLanguage,
      _this.configOverrides,
      _this.createdBy,
      _this.createdById,
      const DeepCollectionEquality().hash(_this.custom),
      _this.disabled,
      const DeepCollectionEquality().hash(_this.filterTags),
      _this.frozen,
      const DeepCollectionEquality().hash(_this.invites),
      const DeepCollectionEquality().hash(_this.members),
      _this.team,
      _this.truncatedById,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelInput;
    return 'ChannelInput(autoTranslationEnabled: ${_this.autoTranslationEnabled}, autoTranslationLanguage: ${_this.autoTranslationLanguage}, configOverrides: ${_this.configOverrides}, createdBy: ${_this.createdBy}, createdById: ${_this.createdById}, custom: ${_this.custom}, disabled: ${_this.disabled}, filterTags: ${_this.filterTags}, frozen: ${_this.frozen}, invites: ${_this.invites}, members: ${_this.members}, team: ${_this.team}, truncatedById: ${_this.truncatedById})';
  }
}
