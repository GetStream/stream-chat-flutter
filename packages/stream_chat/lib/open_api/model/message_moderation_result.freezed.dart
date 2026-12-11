// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_moderation_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageModerationResult {
  @override
  bool operator ==(Object other) {
    final _this = this as MessageModerationResult;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageModerationResult &&
            (identical(other.action, _this.action) || other.action == _this.action) &&
            (identical(
                  other.aiModerationResponse,
                  _this.aiModerationResponse,
                ) ||
                other.aiModerationResponse == _this.aiModerationResponse) &&
            (identical(other.blockedWord, _this.blockedWord) || other.blockedWord == _this.blockedWord) &&
            (identical(other.blocklistName, _this.blocklistName) || other.blocklistName == _this.blocklistName) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.moderatedBy, _this.moderatedBy) || other.moderatedBy == _this.moderatedBy) &&
            (identical(
                  other.moderationThresholds,
                  _this.moderationThresholds,
                ) ||
                other.moderationThresholds == _this.moderationThresholds) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.userBadKarma, _this.userBadKarma) || other.userBadKarma == _this.userBadKarma) &&
            (identical(other.userKarma, _this.userKarma) || other.userKarma == _this.userKarma));
  }

  @override
  int get hashCode {
    final _this = this as MessageModerationResult;
    return Object.hash(
      runtimeType,
      _this.action,
      _this.aiModerationResponse,
      _this.blockedWord,
      _this.blocklistName,
      _this.createdAt,
      _this.messageId,
      _this.moderatedBy,
      _this.moderationThresholds,
      _this.updatedAt,
      _this.userBadKarma,
      _this.userKarma,
    );
  }

  @override
  String toString() {
    final _this = this as MessageModerationResult;
    return 'MessageModerationResult(action: ${_this.action}, aiModerationResponse: ${_this.aiModerationResponse}, blockedWord: ${_this.blockedWord}, blocklistName: ${_this.blocklistName}, createdAt: ${_this.createdAt}, messageId: ${_this.messageId}, moderatedBy: ${_this.moderatedBy}, moderationThresholds: ${_this.moderationThresholds}, updatedAt: ${_this.updatedAt}, userBadKarma: ${_this.userBadKarma}, userKarma: ${_this.userKarma})';
  }
}
