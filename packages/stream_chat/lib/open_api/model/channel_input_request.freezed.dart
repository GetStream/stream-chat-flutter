// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_input_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelInputRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelInputRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelInputRequest &&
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
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.disabled, _this.disabled) || other.disabled == _this.disabled) &&
            (identical(other.frozen, _this.frozen) || other.frozen == _this.frozen) &&
            const DeepCollectionEquality().equals(
              other.invites,
              _this.invites,
            ) &&
            const DeepCollectionEquality().equals(
              other.members,
              _this.members,
            ) &&
            (identical(other.team, _this.team) || other.team == _this.team));
  }

  @override
  int get hashCode {
    final _this = this as ChannelInputRequest;
    return Object.hash(
      runtimeType,
      _this.autoTranslationEnabled,
      _this.autoTranslationLanguage,
      _this.configOverrides,
      _this.createdBy,
      const DeepCollectionEquality().hash(_this.custom),
      _this.disabled,
      _this.frozen,
      const DeepCollectionEquality().hash(_this.invites),
      const DeepCollectionEquality().hash(_this.members),
      _this.team,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelInputRequest;
    return 'ChannelInputRequest(autoTranslationEnabled: ${_this.autoTranslationEnabled}, autoTranslationLanguage: ${_this.autoTranslationLanguage}, configOverrides: ${_this.configOverrides}, createdBy: ${_this.createdBy}, custom: ${_this.custom}, disabled: ${_this.disabled}, frozen: ${_this.frozen}, invites: ${_this.invites}, members: ${_this.members}, team: ${_this.team})';
  }
}
