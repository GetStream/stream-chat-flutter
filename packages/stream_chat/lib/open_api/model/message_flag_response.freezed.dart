// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_flag_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageFlagResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as MessageFlagResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageFlagResponse &&
            (identical(other.approvedAt, _this.approvedAt) || other.approvedAt == _this.approvedAt) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.createdByAutomod, _this.createdByAutomod) ||
                other.createdByAutomod == _this.createdByAutomod) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.details, _this.details) || other.details == _this.details) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.moderationFeedback, _this.moderationFeedback) ||
                other.moderationFeedback == _this.moderationFeedback) &&
            (identical(other.moderationResult, _this.moderationResult) ||
                other.moderationResult == _this.moderationResult) &&
            (identical(other.reason, _this.reason) || other.reason == _this.reason) &&
            (identical(other.rejectedAt, _this.rejectedAt) || other.rejectedAt == _this.rejectedAt) &&
            (identical(other.reviewedAt, _this.reviewedAt) || other.reviewedAt == _this.reviewedAt) &&
            (identical(other.reviewedBy, _this.reviewedBy) || other.reviewedBy == _this.reviewedBy) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as MessageFlagResponse;
    return Object.hash(
      runtimeType,
      _this.approvedAt,
      _this.createdAt,
      _this.createdByAutomod,
      const DeepCollectionEquality().hash(_this.custom),
      _this.details,
      _this.message,
      _this.moderationFeedback,
      _this.moderationResult,
      _this.reason,
      _this.rejectedAt,
      _this.reviewedAt,
      _this.reviewedBy,
      _this.updatedAt,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as MessageFlagResponse;
    return 'MessageFlagResponse(approvedAt: ${_this.approvedAt}, createdAt: ${_this.createdAt}, createdByAutomod: ${_this.createdByAutomod}, custom: ${_this.custom}, details: ${_this.details}, message: ${_this.message}, moderationFeedback: ${_this.moderationFeedback}, moderationResult: ${_this.moderationResult}, reason: ${_this.reason}, rejectedAt: ${_this.rejectedAt}, reviewedAt: ${_this.reviewedAt}, reviewedBy: ${_this.reviewedBy}, updatedAt: ${_this.updatedAt}, user: ${_this.user})';
  }
}
